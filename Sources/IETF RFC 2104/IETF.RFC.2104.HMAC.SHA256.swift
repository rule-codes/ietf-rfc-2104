internal import Byte
internal import CPU
public import NIST_FIPS_180

extension IETF.RFC.`2104`.HMAC {

    public struct SHA256: Sendable {
        var inner = NIST.FIPS.`180`.SHA256.Hasher()
        var outer = NIST.FIPS.`180`.SHA256.Hasher()

        public init(key: Span<UInt8>) {
            CPU.Secret.mark(key.bytes)
            var block = InlineArray<64, UInt8>(repeating: 0)
            defer { CPU.Secret.wipe(&block) }
            if key.count > 64 {
                var digest = NIST.FIPS.`180`.SHA256.digest(key.bytes)
                do {
                    let bytes = digest.span
                    for index in block.indices where index < bytes.count { block[index] = bytes[index].bitPattern }
                }
                withUnsafeMutableBytes(of: &digest) { buffer in
                    var bytes = unsafe MutableRawSpan(_unsafeBytes: buffer)
                    CPU.Secret.wipe(&bytes)
                }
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
        unsafe CPU.Secret.mark(digest.span.bytes)
        var outer = outer
        unsafe outer.update(digest.span.bytes)
        let code = outer.finalize()
        unsafe CPU.Secret.mark(code.span.bytes)
        return code
    }

    public func verify(_ code: Span<UInt8>) -> Bool {
        let digest = finalize()
        unsafe CPU.Secret.mark(digest.span.bytes)
        let expected = digest.span
        guard code.count <= expected.count, code.count >= expected.count / 2 else { return false }
        var difference: UInt8 = 0
        for index in code.indices {
            difference |= code[index] ^ expected[index].bitPattern
        }
        return CPU.Secret.release(difference) == 0
    }
}
