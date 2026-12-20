internal import Byte
internal import NIST_FIPS_180_4

extension IETF.RFC.`2104`.Hash {

    public static let sha1 = IETF.RFC.`2104`.Hash(blockLength: 64, outputLength: 20) { bytes in
        array(NIST.FIPS.`180`.`4`.SHA1.digest(bytes.span.bytes))
    }

    public static let sha256 = IETF.RFC.`2104`.Hash(blockLength: 64, outputLength: 32) { bytes in
        array(NIST.FIPS.`180`.`4`.SHA256.digest(bytes.span.bytes))
    }

    public static let sha384 = IETF.RFC.`2104`.Hash(blockLength: 128, outputLength: 48) { bytes in
        array(NIST.FIPS.`180`.`4`.SHA384.digest(bytes.span.bytes))
    }

    public static let sha512 = IETF.RFC.`2104`.Hash(blockLength: 128, outputLength: 64) { bytes in
        array(NIST.FIPS.`180`.`4`.SHA512.digest(bytes.span.bytes))
    }

    static func array(_ digest: NIST.FIPS.`180`.`4`.Digest) -> [UInt8] {
        let span = digest.span
        var result: [UInt8] = []
        result.reserveCapacity(span.count)
        for index in span.indices {
            result.append(span[index].underlying)
        }
        return result
    }
}
