internal import NIST_FIPS_180

extension IETF.RFC.`2104`.Hash {

    public static let sha1 = IETF.RFC.`2104`.Hash(blockLength: 64, outputLength: 20) { bytes in
        [UInt8](bitPatterns: NIST.FIPS.`180`.SHA1.digest(bytes.span.bytes))
    }

    public static let sha256 = IETF.RFC.`2104`.Hash(blockLength: 64, outputLength: 32) { bytes in
        [UInt8](bitPatterns: NIST.FIPS.`180`.SHA256.digest(bytes.span.bytes))
    }

    public static let sha384 = IETF.RFC.`2104`.Hash(blockLength: 128, outputLength: 48) { bytes in
        [UInt8](bitPatterns: NIST.FIPS.`180`.SHA384.digest(bytes.span.bytes))
    }

    public static let sha512 = IETF.RFC.`2104`.Hash(blockLength: 128, outputLength: 64) { bytes in
        [UInt8](bitPatterns: NIST.FIPS.`180`.SHA512.digest(bytes.span.bytes))
    }
}
