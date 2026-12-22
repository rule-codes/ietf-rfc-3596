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
        let s = address.segments
        var name = ""
        name.reserveCapacity(64 + suffix.utf8.count)

        func append(_ segment: UInt16) {
            var rest = segment
            for _ in 0..<4 {
                let nibble = UInt8(truncatingIfNeeded: rest & 0xF)
                let digit = nibble < 10 ? 0x30 + nibble : 0x57 + nibble
                name.unicodeScalars.append(Unicode.Scalar(digit))
                name.unicodeScalars.append(".")
                rest >>= 4
            }
        }

        append(s.7)
        append(s.6)
        append(s.5)
        append(s.4)
        append(s.3)
        append(s.2)
        append(s.1)
        append(s.0)
        name.append(suffix)
        return name
    }
}
