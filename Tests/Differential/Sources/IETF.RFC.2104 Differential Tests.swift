import Byte
import Foundation
import IETF_RFC_2104
import NIST_FIPS_180
import Test_Differential
import Testing

@Suite(.timeLimit(.minutes(120)))
struct `IETF.RFC.2104 Differential Tests` {
    static let count = ProcessInfo.processInfo.environment["DIFFERENTIAL_INPUTS"].flatMap(UInt.init) ?? 10_000

    static let seed =
        ProcessInfo.processInfo.environment["DIFFERENTIAL_SEED"].flatMap(UInt64.init)
        ?? .random(in: .min ... .max)

    static let algorithms: [Test::Test.Differential.Libcrypto.Algorithm] = [.sha1, .sha256, .sha384, .sha512]

    struct Parts {
        var rest: ArraySlice<UInt8>

        init(_ input: [Byte]) {
            rest = input.map(\.bitPattern)[...]
        }

        mutating func number() -> Int {
            let high = Int(rest.popFirst() ?? 0)
            return high << 8 | Int(rest.popFirst() ?? 0)
        }

        mutating func take(upTo limit: Int) -> [UInt8] {
            let wanted = number()
            let part = rest.prefix(wanted % (min(limit, rest.count) + 1))
            rest = rest.dropFirst(part.count)
            return Array(part)
        }
    }

    static func bytes(_ values: [UInt8]) -> [Byte] {
        values.map { Byte(bitPattern: $0) }
    }

    static func streamed(_ message: [UInt8], key: [UInt8]) -> [UInt8] {
        var hmac = IETF.RFC.`2104`.HMAC.SHA256(key: key.span)
        let split = message.first.map { Int($0) % message.count } ?? 0
        hmac.update(Array(message.prefix(split)).span)
        hmac.update(Array(message.dropFirst(split)).span)
        return [UInt8](bitPatterns: hmac.finalize())
    }

    @Test(arguments: algorithms)
    func `HMAC is libcrypto's`(_ algorithm: Test::Test.Differential.Libcrypto.Algorithm) throws {
        let (hash, block): (IETF.RFC.`2104`.Hash, Int) =
            switch algorithm {
            case .sha1: (.sha1, 64)
            case .sha256: (.sha256, 64)
            case .sha384: (.sha384, 128)
            default: (.sha512, 128)
            }
        let reference = try Test::Test.Differential.Libcrypto.HMAC(algorithm)
        let split = { (input: [Byte]) -> (key: [UInt8], message: [UInt8]) in
            var parts = Parts(input)
            let key = parts.take(upTo: 3 * block)
            return (key, Array(parts.rest))
        }
        print("HMAC \(algorithm): \(Self.count) inputs, seed \(Self.seed)")
        try Test::Test.Differential.check(Test::Test.Property(count: Cardinal(Self.count), seed: Self.seed), block: Cardinal(UInt(block))) { input in
            let (key, message) = split(input)
            let code = IETF.RFC.`2104`.HMAC(hash).code(for: message, key: key)
            guard algorithm == .sha256 else { return Self.bytes(code) }
            let other = Self.streamed(message, key: key)
            return Self.bytes(other == code ? code : other)
        } against: { (input: [Byte]) throws(Test::Test.Differential.Libcrypto.Error) in
            let (key, message) = split(input)
            return try reference(Self.bytes(message), key: Self.bytes(key))
        }
    }
}
