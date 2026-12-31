internal import NIST_FIPS_180

extension IETF.RFC.`2104`.Hash {

    public static let sha1 = IETF.RFC.`2104`.Hash(block: 64, output: 20, .sha1)

    public static let sha256 = IETF.RFC.`2104`.Hash(block: 64, output: 32, .sha256)

    public static let sha384 = IETF.RFC.`2104`.Hash(block: 128, output: 48, .sha384)

    public static let sha512 = IETF.RFC.`2104`.Hash(block: 128, output: 64, .sha512)
}

extension IETF.RFC.`2104`.Hash {

    public func callAsFunction(_ bytes: [UInt8]) -> [UInt8] {
        switch algorithm {
        case .sha1: [UInt8](bitPatterns: NIST.FIPS.`180`.SHA1.digest(bytes.span.bytes))
        case .sha256: [UInt8](bitPatterns: NIST.FIPS.`180`.SHA256.digest(bytes.span.bytes))
        case .sha384: [UInt8](bitPatterns: NIST.FIPS.`180`.SHA384.digest(bytes.span.bytes))
        case .sha512: [UInt8](bitPatterns: NIST.FIPS.`180`.SHA512.digest(bytes.span.bytes))
        }
    }
}
