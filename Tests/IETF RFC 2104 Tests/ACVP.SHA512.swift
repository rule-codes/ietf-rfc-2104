extension ACVP {
    enum SHA512 {}
}

extension ACVP.SHA512 {

    static let samples: [ACVP.Code] = [
        samples01,
        samples02,
        samples03,
    ].flatMap { $0 }
}
