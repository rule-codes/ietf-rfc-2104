extension IETF.RFC.`2104`.Hash {

    @frozen public enum Error: Swift.Error, Hashable {
        case blockLength
        case outputLength
    }
}
