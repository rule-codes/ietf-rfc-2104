extension IETF.RFC.`2104`.Hash {

    @usableFromInline
    enum Algorithm: Sendable {
        case sha1
        case sha256
        case sha384
        case sha512
    }
}
