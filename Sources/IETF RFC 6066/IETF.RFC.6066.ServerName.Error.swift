extension IETF.RFC.`6066`.ServerName {
    @frozen public enum Error: Swift.Error, Equatable {
        case unknownNameType(_ rawValue: UInt8)

        case invalidHostName(_ error: IETF.RFC.`6066`.Host.Name.Error)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.ServerName.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .unknownNameType(let rawValue):
            return "TLS server_name has unknown name_type \(rawValue) (only host_name(0) is defined)"

        case .invalidHostName(let error):
            return "TLS server_name has invalid host_name: \(error)"

        case .truncated:
            return "TLS server_name entry truncated"

        case .trailingData(let remaining):
            return "TLS server_name entry has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.ServerName.Error: Swift.Hashable {}
