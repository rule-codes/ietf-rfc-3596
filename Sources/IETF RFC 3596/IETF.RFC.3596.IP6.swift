import IETF_RFC_1035
public import IETF_RFC_4291

extension IETF.RFC.`3596` {
    public enum IP6 {}
}

extension IETF.RFC.`3596`.IP6 {
    @available(*, deprecated, message: "IP6.ARPA is IP6: delete .ARPA")
    public typealias ARPA = IETF.RFC.`3596`.IP6
}

extension IETF.RFC.`3596`.IP6 {
    public static let suffix = "ip6.arpa"

    public static func domain(for address: IETF.RFC.`4291`.IPv6.Address) -> String {
        let segments = [
            address.segments.0, address.segments.1,
            address.segments.2, address.segments.3,
            address.segments.4, address.segments.5,
            address.segments.6, address.segments.7,
        ]

        var nibbles: [Character] = []
        nibbles.reserveCapacity(32)

        for segment in segments.reversed() {
            for shift in [0, 4, 8, 12] {
                let nibble = (segment >> shift) & 0xF
                let char = Character(String(nibble, radix: 16, uppercase: false))
                nibbles.append(char)
            }
        }

        return nibbles.map(String.init).joined(separator: ".") + "." + suffix
    }
}
