extension IETF.RFC.`6066`.Host.Name {
    @frozen public enum Error: Swift.Error, Equatable {
        case empty

        case tooLong(_ length: Int)

        case nonASCII

        case trailingDot

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.Host.Name.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "TLS server_name host_name cannot be empty"

        case .tooLong(let length):
            return "TLS server_name host_name too long: \(length) bytes (max 65535)"

        case .nonASCII:
            return "TLS server_name host_name must be ASCII (A-label encode internationalized names)"

        case .trailingDot:
            return "TLS server_name host_name must not have a trailing dot"

        case .truncated:
            return "TLS server_name host_name truncated"

        case .trailingData(let remaining):
            return "TLS server_name host_name has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.Host.Name.Error: Swift.Hashable {}
