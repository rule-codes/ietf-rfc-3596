public import IETF_RFC_4291

extension IETF.RFC.`3596`.AAAA {
    public enum Error: Swift.Error, Equatable {
        case invalidLength(_ length: Int)

        case invalidAddress(_ underlying: IETF.RFC.`4291`.IPv6.Address.Error)
    }
}

extension IETF.RFC.`3596`.AAAA.Error: CustomStringConvertible {
    public var description: String {
        var text = ""
        switch self {
        case .invalidLength(let length):
            text.reserveCapacity(64)
            text.append("AAAA record requires exactly 16 bytes, got ")
            text.append(String(length))

        case .invalidAddress(let error):
            let underlying = String(describing: error)
            text.reserveCapacity(22 + underlying.utf8.count)
            text.append("Invalid IPv6 address: ")
            text.append(underlying)
        }
        return text
    }
}

extension IETF.RFC.`3596`.AAAA.Error: Swift.Hashable {}
