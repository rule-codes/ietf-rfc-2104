extension IETF.RFC.`2104` {

    @frozen public struct Hash {

        public let blockLength: Int

        public let outputLength: Int

        @usableFromInline
        let algorithm: Algorithm

        init(block: Int, output: Int, _ algorithm: Algorithm) {
            self.blockLength = block
            self.outputLength = output
            self.algorithm = algorithm
        }
    }
}

extension IETF.RFC.`2104`.Hash: Swift.Equatable {}
extension IETF.RFC.`2104`.Hash: Swift.Hashable {}
