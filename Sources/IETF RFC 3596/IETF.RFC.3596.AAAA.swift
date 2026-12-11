import ASCII
public import Binary
public import Byte
public import IETF_RFC_4291
import IETF_RFC_5952

extension IETF.RFC.`3596` {
    public struct AAAA: Sendable, Hashable {
        public let address: IETF.RFC.`4291`.IPv6.Address

        public init(address: IETF.RFC.`4291`.IPv6.Address) {
            self.address = address
        }
    }
}

extension IETF.RFC.`3596`.AAAA: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ record: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`4291`.IPv6.Address.serialize(record.address, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        guard bytes.count == 16 else {
            throw Error.invalidLength(bytes.count)
        }
        do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
            let address = try IETF.RFC.`4291`.IPv6.Address(binary: bytes)
            self.init(address: address)
        } catch {
            throw Error.invalidAddress(error)
        }
    }
}

extension IETF.RFC.`3596`.AAAA: CustomStringConvertible {
    public var description: String {
        var codes: [ASCII.Code] = []
        IETF.RFC.`4291`.IPv6.Address.Text.Canonical().serialize(address, into: &codes)
        return String(decoding: codes.lazy.map(\.underlying), as: UTF8.self)
    }
}
