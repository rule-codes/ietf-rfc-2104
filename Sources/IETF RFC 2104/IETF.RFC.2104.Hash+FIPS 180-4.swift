internal import Byte
internal import FIPS_180_4

extension IETF.RFC.`2104`.Hash {

    public static let sha1 = IETF.RFC.`2104`.Hash(blockLength: 64, outputLength: 20) { bytes in
        NIST.FIPS.`180`.`4`.SHA1.digest(bytes.map(Byte.init(_:))).bytes.map(\.underlying)
    }

    public static let sha256 = IETF.RFC.`2104`.Hash(blockLength: 64, outputLength: 32) { bytes in
        NIST.FIPS.`180`.`4`.SHA256.digest(bytes.map(Byte.init(_:))).bytes.map(\.underlying)
    }

    public static let sha384 = IETF.RFC.`2104`.Hash(blockLength: 128, outputLength: 48) { bytes in
        NIST.FIPS.`180`.`4`.SHA384.digest(bytes.map(Byte.init(_:))).bytes.map(\.underlying)
    }

    public static let sha512 = IETF.RFC.`2104`.Hash(blockLength: 128, outputLength: 64) { bytes in
        NIST.FIPS.`180`.`4`.SHA512.digest(bytes.map(Byte.init(_:))).bytes.map(\.underlying)
    }
}
