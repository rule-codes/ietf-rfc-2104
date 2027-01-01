internal import NIST_FIPS_180

extension IETF.RFC.`2104`.Hash {

    protocol Engine {
        init()
        mutating func update(_ bytes: borrowing RawSpan)
        func finalize() -> NIST.FIPS.`180`.Digest
    }
}

extension NIST.FIPS.`180`.SHA1.Hasher: IETF.RFC.`2104`.Hash.Engine {}
extension NIST.FIPS.`180`.SHA256.Hasher: IETF.RFC.`2104`.Hash.Engine {}
extension NIST.FIPS.`180`.SHA384.Hasher: IETF.RFC.`2104`.Hash.Engine {}
extension NIST.FIPS.`180`.SHA512.Hasher: IETF.RFC.`2104`.Hash.Engine {}
