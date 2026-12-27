extension IETF.RFC.`3596`.AAAA {
    public enum Error: Swift.Error, Equatable {
        case invalidLength(_ length: Int)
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
        }
        return text
    }
}

extension IETF.RFC.`3596`.AAAA.Error: Swift.Hashable {}
