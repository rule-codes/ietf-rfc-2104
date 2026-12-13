extension IETF.RFC.`2104` {

    @frozen public struct Hash: Sendable {

        public let blockLength: Int

        public let outputLength: Int

        @usableFromInline
        let function: @Sendable ([UInt8]) -> [UInt8]

        public init(
            blockLength: Cardinal,
            outputLength: Cardinal,
            _ function: @escaping @Sendable ([UInt8]) -> [UInt8]
        ) {
            precondition(blockLength > .zero && outputLength > .zero && outputLength <= blockLength)
            self.blockLength = Int(bitPattern: blockLength)
            self.outputLength = Int(bitPattern: outputLength)
            self.function = function
        }
    }
}

extension IETF.RFC.`2104`.Hash {

    @inlinable
    public func callAsFunction(_ bytes: [UInt8]) -> [UInt8] {
        function(bytes)
    }
}
