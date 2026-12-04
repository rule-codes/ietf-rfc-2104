extension IETF.RFC.`2104` {

    /// The iterated hash function `H` that HMAC is built on (RFC 2104, section 2): its input block length `B` and
    /// output length `L` in bytes, and the function itself.
    public struct Hash: Sendable {

        /// `B`: the byte length of one input block.
        public let blockLength: Int

        /// `L`: the byte length of one output.
        public let outputLength: Int

        @usableFromInline
        let function: @Sendable ([UInt8]) -> [UInt8]

        /// A hash with block length `B` and output length `L`; `function` must always return `outputLength` bytes.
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

    /// The hash of `bytes`.
    @inlinable
    public func callAsFunction(_ bytes: [UInt8]) -> [UInt8] {
        function(bytes)
    }
}

extension IETF.RFC.`2104`.Hash {

    @available(
        *,
        deprecated,
        message: "rewrite: Hash.init(blockLength: Cardinal(UInt($0)), outputLength: Cardinal(UInt($1)), $2)"
    )
    @_disfavoredOverload
    public init(
        blockLength: some BinaryInteger,
        outputLength: some BinaryInteger,
        _ function: @escaping @Sendable ([UInt8]) -> [UInt8]
    ) {
        self.init(blockLength: Cardinal(UInt(blockLength)), outputLength: Cardinal(UInt(outputLength)), function)
    }
}
