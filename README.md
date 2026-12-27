# ietf-rfc-3596

Use this package when you encode or decode the RDATA of a DNS AAAA record, or need the ip6.arpa name for a reverse lookup of an IPv6 address.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-3596", branch: "main")`
- `.product(name: "IETF RFC 3596", package: "ietf-rfc-3596")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 3596` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_3596

- `IETF.RFC.3596` (enum)
- `IETF.RFC.3596.AAAA` (struct)
- `IETF.RFC.3596.AAAA.Error` (enum)
- `IETF.RFC.3596.IP6` (enum)
- `IETF.RFC.3596.IP6.ARPA` (typealias)
