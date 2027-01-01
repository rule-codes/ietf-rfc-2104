internal import Byte
internal import CPU
internal import NIST_FIPS_180

extension IETF.RFC.`2104` {

    @frozen public struct HMAC {

        public let hash: Hash

        public init(_ hash: Hash) {
            self.hash = hash
        }
    }
}

extension IETF.RFC.`2104`.HMAC {

    public func code(for message: [UInt8], key: [UInt8]) -> [UInt8] {
        CPU.Secret.mark(key.span.bytes)
        switch hash.algorithm {
        case .sha1: return code(NIST.FIPS.`180`.SHA1.Hasher.self, for: message, key: key)
        case .sha256: return code(NIST.FIPS.`180`.SHA256.Hasher.self, for: message, key: key)
        case .sha384: return code(NIST.FIPS.`180`.SHA384.Hasher.self, for: message, key: key)
        case .sha512: return code(NIST.FIPS.`180`.SHA512.Hasher.self, for: message, key: key)
        }
    }

    private func code<Engine: IETF.RFC.`2104`.Hash.Engine>(_: Engine.Type, for message: [UInt8], key: [UInt8]) -> [UInt8] {
        let length = hash.blockLength
        var block = InlineArray<128, UInt8>(repeating: 0)
        defer { CPU.Secret.wipe(&block) }
        if key.count > length {
            var shortening = Engine()
            shortening.update(key.span.bytes)
            var digest = shortening.finalize()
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
        var inner = Engine()
        inner.update(block.span.bytes.extracting(0..<length))
        inner.update(message.span.bytes)
        let digest = inner.finalize()
        unsafe CPU.Secret.mark(digest.span.bytes)
        for index in block.indices { block[index] ^= 0x36 ^ 0x5c }
        var outer = Engine()
        outer.update(block.span.bytes.extracting(0..<length))
        unsafe outer.update(digest.span.bytes)
        return [UInt8](bitPatterns: outer.finalize())
    }

    public func verify(_ code: [UInt8], for message: [UInt8], key: [UInt8]) -> Bool {
        CPU.Secret.mark(key.span.bytes)
        let expected = self.code(for: message, key: key)
        CPU.Secret.mark(expected.span.bytes)
        guard code.count <= expected.count,
            code.count >= max(expected.count / 2, 10)
        else { return false }
        var difference: UInt8 = 0
        for index in code.indices {
            difference |= code[index] ^ expected[index]
        }
        return CPU.Secret.release(difference) == 0
    }
}

extension IETF.RFC.`2104`.HMAC: Swift.Equatable {}
extension IETF.RFC.`2104`.HMAC: Swift.Hashable {}
