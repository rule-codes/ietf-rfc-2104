#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_2104
    import Testing

    extension Allocations {
        private static let key: [UInt8] = Array(repeating: 0x0b, count: 20)
        private static let message: [UInt8] = Array("Hi There".utf8)

        @Test
        func `HMAC code hashes an inner and an outer block`() {
            Self.record("IETF.RFC.`2104`.HMAC.code(for:key:)", expected: 3) {
                Benchmark.consume(IETF.RFC.`2104`.HMAC(.sha256).code(for: Self.message, key: Self.key))
            }
        }

        @Test
        func `HMAC verify computes the expected code`() {
            let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: Self.message, key: Self.key)
            Self.record("IETF.RFC.`2104`.HMAC.verify(_:for:key:)", expected: 3) {
                Benchmark.consume(IETF.RFC.`2104`.HMAC(.sha256).verify(code, for: Self.message, key: Self.key))
            }
        }
    }
#endif
