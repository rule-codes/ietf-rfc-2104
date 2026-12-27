# ietf-rfc-2104

Use this package to compute or check an HMAC, the keyed message authentication code of RFC 2104.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main")`
- `.product(name: "IETF RFC 2104", package: "ietf-rfc-2104")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 2104` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_2104

- `IETF.RFC.2104` (enum)
- `IETF.RFC.2104.HMAC` (struct)
- `IETF.RFC.2104.HMAC.SHA256` (struct)
- `IETF.RFC.2104.Hash` (struct)
