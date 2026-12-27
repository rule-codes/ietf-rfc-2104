import IETF_RFC_2104
import Testing

@Suite struct `IETF.RFC.2104.Hash Tests` {
    typealias Hash = IETF.RFC.`2104`.Hash

    static func hash(_ blockLength: Cardinal, _ outputLength: Cardinal) throws(Hash.Error) -> Hash {
        try Hash(blockLength: blockLength, outputLength: outputLength) { Array($0.prefix(1)) }
    }

    @Test func `a hash keeps the lengths of its block and its output, and hashes with its function`() throws {
        let hash = try Self.hash(4, 1)
        #expect(hash.blockLength == 4 && hash.outputLength == 1)
        #expect(hash([7, 8, 9]) == [7])
    }

    @Test func `an output as long as the block is the longest`() throws {
        #expect(try Self.hash(1, 1).outputLength == 1)
        #expect(throws: Hash.Error.outputLength) { try Self.hash(1, 2) }
    }

    @Test func `a length of zero is refused`() {
        #expect(throws: Hash.Error.blockLength) { try Self.hash(0, 0) }
        #expect(throws: Hash.Error.blockLength) { try Self.hash(0, 1) }
        #expect(throws: Hash.Error.outputLength) { try Self.hash(1, 0) }
    }

    @Test func `a length that no array can have is refused`() {
        let long = Cardinal(UInt(Int.max) + 1)
        #expect(throws: Hash.Error.blockLength) { try Self.hash(long, 1) }
        #expect(throws: Hash.Error.outputLength) { try Self.hash(1, long) }
    }

    @Test func `the hashes of FIPS 180 have the block and output lengths the standard gives`() {
        let hashes = [Hash.sha1, .sha256, .sha384, .sha512]
        #expect(hashes.map(\.blockLength) == [64, 64, 128, 128])
        #expect(hashes.map(\.outputLength) == [20, 32, 48, 64])
        #expect(hashes.map { $0([]).count } == [20, 32, 48, 64])
    }
}
