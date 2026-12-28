extension ACVP {
    enum SHA1 {}
}

extension ACVP.SHA1 {

    static let samples: [ACVP.Code] = [
        samples01,
        samples02,
        samples03,
    ].flatMap { $0 }
}
