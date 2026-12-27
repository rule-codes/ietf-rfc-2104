internal import Byte
public import NIST_FIPS_180

extension IETF.RFC.`2104`.HMAC {

    public struct SHA256: Sendable {
        var inner = NIST.FIPS.`180`.SHA256.Hasher()
        var outer = NIST.FIPS.`180`.SHA256.Hasher()

        public init(key: Span<UInt8>) {
            var block = InlineArray<64, UInt8>(repeating: 0)
            if key.count > 64 {
                let digest = NIST.FIPS.`180`.SHA256.digest(key.bytes)
                let bytes = digest.span
                for index in block.indices where index < bytes.count { block[index] = bytes[index].bitPattern }
            } else {
                for index in block.indices where index < key.count { block[index] = key[index] }
            }
            for index in block.indices { block[index] ^= 0x36 }
            inner.update(block.span.bytes)
            for index in block.indices { block[index] ^= 0x36 ^ 0x5c }
            outer.update(block.span.bytes)
        }
    }
}

extension IETF.RFC.`2104`.HMAC.SHA256 {

    public mutating func update(_ bytes: Span<UInt8>) {
        inner.update(bytes.bytes)
    }

    public func finalize() -> NIST.FIPS.`180`.Digest {
        let digest = inner.finalize()
        var outer = outer
        unsafe outer.update(digest.span.bytes)
        return outer.finalize()
    }

    public func verify(_ code: Span<UInt8>) -> Bool {
        let digest = finalize()
        let expected = digest.span
        guard code.count <= expected.count, code.count >= expected.count / 2 else { return false }
        var difference: UInt8 = 0
        for index in code.indices {
            difference |= code[index] ^ expected[index].bitPattern
        }
        return difference == 0
    }
}
