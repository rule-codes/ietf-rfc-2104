import Testing

enum ACVP {

    static let repository = "https://github.com/usnistgov/ACVP-Server"
    static let commit = "3adf0837732eab0f801b387692b2db2166687208"
    static let licence = "the notice of NIST, the source, with a copy in Fixtures/ACVP LICENSE"

    struct Code: Sendable, CustomTestStringConvertible {
        let id: Int
        let key: String
        let message: String
        let code: String

        var testDescription: String { "\(id): \(code.count * 4)-bit code" }
    }
}
