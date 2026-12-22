extension IETF.RFC.`6066`.ServerNameList {
    @frozen public enum Error: Swift.Error, Equatable {
        case empty

        case duplicateNameType(_ nameType: IETF.RFC.`6066`.ServerName.NameType)

        case listTooLong(_ length: Int)

        case unknownNameType(_ rawValue: UInt8)

        case invalidHostName(_ error: IETF.RFC.`6066`.Host.Name.Error)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.ServerNameList.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "TLS server_name list requires at least one name"

        case .duplicateNameType(let nameType):
            return "TLS server_name list has more than one name of type \(nameType)"

        case .listTooLong(let length):
            return "TLS server_name list too long: \(length) bytes (max 65535)"

        case .unknownNameType(let rawValue):
            return "TLS server_name list has unknown name_type \(rawValue) (only host_name(0) is defined)"

        case .invalidHostName(let error):
            return "TLS server_name list has invalid host_name: \(error)"

        case .truncated:
            return "TLS server_name list truncated"

        case .trailingData(let remaining):
            return "TLS server_name list has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.ServerNameList.Error: Swift.Hashable {}
