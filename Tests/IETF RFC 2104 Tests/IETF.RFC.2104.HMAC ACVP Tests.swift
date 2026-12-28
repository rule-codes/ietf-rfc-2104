import Byte
import IETF_RFC_2104
import NIST_FIPS_180
import Testing

@Suite
struct `IETF.RFC.2104.HMAC ACVP Tests` {

    static func check(_ sample: ACVP.Code, with hash: IETF.RFC.`2104`.Hash) {
        let code = IETF.RFC.`2104`.HMAC(hash).code(for: hex(sample.message), key: hex(sample.key))
        let expected = hex(sample.code)
        #expect(Array(code.prefix(expected.count)) == expected)
    }

    @Test
    func `the sample files hold every case`() {
        #expect(ACVP.SHA1.samples.count == 150)
        #expect(ACVP.SHA256.samples.count == 150)
        #expect(ACVP.SHA384.samples.count == 150)
        #expect(ACVP.SHA512.samples.count == 150)
    }

    @Test(arguments: ACVP.SHA1.samples)
    func `HMAC-SHA-1 gives the code NIST states`(sample: ACVP.Code) {
        Self.check(sample, with: .sha1)
    }

    @Test(arguments: ACVP.SHA256.samples)
    func `HMAC-SHA-256 gives the code NIST states`(sample: ACVP.Code) {
        Self.check(sample, with: .sha256)
    }

    @Test(arguments: ACVP.SHA256.samples)
    func `the streaming HMAC-SHA-256 gives the code NIST states`(sample: ACVP.Code) {
        let key = hex(sample.key)
        let message = hex(sample.message)
        var hmac = IETF.RFC.`2104`.HMAC.SHA256(key: key.span)
        hmac.update(message.span)
        let digest = hmac.finalize()
        let expected = hex(sample.code)
        #expect(digest.span.indices.prefix(expected.count).map { digest.span[$0].bitPattern } == expected)
    }

    @Test(arguments: ACVP.SHA384.samples)
    func `HMAC-SHA-384 gives the code NIST states`(sample: ACVP.Code) {
        Self.check(sample, with: .sha384)
    }

    @Test(arguments: ACVP.SHA512.samples)
    func `HMAC-SHA-512 gives the code NIST states`(sample: ACVP.Code) {
        Self.check(sample, with: .sha512)
    }
}
