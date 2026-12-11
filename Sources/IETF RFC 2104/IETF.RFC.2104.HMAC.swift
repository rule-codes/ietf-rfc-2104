extension IETF.RFC.`2104` {

    @frozen public struct HMAC: Sendable {

        public let hash: Hash

        public init(_ hash: Hash) {
            self.hash = hash
        }
    }
}

extension IETF.RFC.`2104`.HMAC {

    public func code(for message: [UInt8], key: [UInt8]) -> [UInt8] {
        let block = hash.blockLength
        var padded = key.count > block ? hash(key) : key
        padded += [UInt8](repeating: 0, count: block - padded.count)
        let inner = hash(padded.map { $0 ^ 0x36 } + message)
        return hash(padded.map { $0 ^ 0x5c } + inner)
    }

    public func verify(_ code: [UInt8], for message: [UInt8], key: [UInt8]) -> Bool {
        let expected = self.code(for: message, key: key)
        guard code.count <= expected.count,
            code.count >= max(expected.count / 2, 10)
        else { return false }
        var difference: UInt8 = 0
        for index in code.indices {
            difference |= code[index] ^ expected[index]
        }
        return difference == 0
    }
}
