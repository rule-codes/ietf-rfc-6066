extension IETF.RFC.`6066`.TrustedAuthorities {
    @frozen public enum Error: Swift.Error, Equatable {
        case unknownIdentifierType(_ rawValue: UInt8)

        case invalidDistinguishedName(_ error: IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error)

        case listTooLong(_ length: Int)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.TrustedAuthorities.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .unknownIdentifierType(let rawValue):
            return "TLS trusted_ca_keys has unknown identifier_type \(rawValue)"

        case .invalidDistinguishedName(let error):
            return "TLS trusted_ca_keys has an invalid x509_name: \(error)"

        case .listTooLong(let length):
            return "TLS trusted_ca_keys list too long: \(length) bytes (max 65535)"

        case .truncated:
            return "TLS trusted_ca_keys truncated"

        case .trailingData(let remaining):
            return "TLS trusted_ca_keys has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthorities.Error: Swift.Hashable {}
