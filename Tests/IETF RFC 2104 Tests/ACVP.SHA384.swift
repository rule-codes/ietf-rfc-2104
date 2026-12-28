extension ACVP {
    enum SHA384 {}
}

extension ACVP.SHA384 {

    static let samples: [ACVP.Code] = [
        samples01,
        samples02,
        samples03,
    ].flatMap { $0 }
}
