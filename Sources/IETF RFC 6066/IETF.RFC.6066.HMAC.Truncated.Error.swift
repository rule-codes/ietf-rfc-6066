extension IETF.RFC.`6066`.HMAC.Truncated {
    @frozen public enum Error: Swift.Error, Equatable {
        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.HMAC.Truncated.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .trailingData(let remaining):
            return "TLS truncated_hmac body must be empty, found \(remaining) bytes"
        }
    }
}

extension IETF.RFC.`6066`.HMAC.Truncated.Error: Swift.Hashable {}
