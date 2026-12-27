extension IETF.RFC.`2104` {

    @frozen public struct Hash {

        public let blockLength: Int

        public let outputLength: Int

        @usableFromInline
        let function: @Sendable ([UInt8]) -> [UInt8]

        public init(
            blockLength: Cardinal,
            outputLength: Cardinal,
            _ function: @escaping @Sendable ([UInt8]) -> [UInt8]
        ) throws(Error) {
            guard let block = Int(exactly: blockLength), block > 0 else { throw .blockLength }
            guard let output = Int(exactly: outputLength), output > 0, output <= block else { throw .outputLength }
            self.init(block: block, output: output, function)
        }

        init(block: Int, output: Int, _ function: @escaping @Sendable ([UInt8]) -> [UInt8]) {
            self.blockLength = block
            self.outputLength = output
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
