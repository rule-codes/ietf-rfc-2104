internal import CPU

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
        let block = hash.blockLength
        var shortened = key.count > block ? hash(key) : key
        var padded: [UInt8] = []
        let (capacity, overflows) = block.addingReportingOverflow(max(message.count, hash.outputLength))
        if !overflows { padded.reserveCapacity(capacity) }
        Self.pad(shortened, to: block, with: 0x36, into: &padded)
        padded += message
        let inner = hash(padded)
        padded.removeAll(keepingCapacity: true)
        Self.pad(shortened, to: block, with: 0x5c, into: &padded)
        padded += inner
        let code = hash(padded)
        CPU.Secret.wipe(&padded)
        if key.count > block { CPU.Secret.wipe(&shortened) }
        return code
    }

    static func pad(_ key: [UInt8], to block: Int, with mask: UInt8, into buffer: inout [UInt8]) {
        while buffer.count < block {
            let index = buffer.count
            buffer.append((index < key.count ? key[index] : 0) ^ mask)
        }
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
