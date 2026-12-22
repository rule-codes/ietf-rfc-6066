extension IETF.RFC.`6066`.Fragment.Length {
    @frozen public enum Error: Swift.Error, Equatable {
        case unknownLength(_ rawValue: UInt8)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.Fragment.Length.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .unknownLength(let rawValue):
            return "TLS max_fragment_length has illegal value \(rawValue) (allowed: 1...4)"

        case .truncated:
            return "TLS max_fragment_length truncated"

        case .trailingData(let remaining):
            return "TLS max_fragment_length has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.Fragment.Length.Error: Swift.Hashable {}
