extension ACVP {
    enum SHA256 {}
}

extension ACVP.SHA256 {

    static let samples: [ACVP.Code] = [
        samples01,
        samples02,
        samples03,
    ].flatMap { $0 }
}
