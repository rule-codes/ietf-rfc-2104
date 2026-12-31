import IETF_RFC_2104
import Testing

@Suite struct `IETF.RFC.2104.Hash Tests` {
    typealias Hash = IETF.RFC.`2104`.Hash

    @Test func `the hashes of FIPS 180 have the block and output lengths the standard gives`() {
        let hashes = [Hash.sha1, .sha256, .sha384, .sha512]
        #expect(hashes.map(\.blockLength) == [64, 64, 128, 128])
        #expect(hashes.map(\.outputLength) == [20, 32, 48, 64])
        #expect(hashes.map { $0([]).count } == [20, 32, 48, 64])
    }
}
