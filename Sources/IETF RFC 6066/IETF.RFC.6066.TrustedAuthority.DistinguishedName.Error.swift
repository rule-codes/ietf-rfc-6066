extension IETF.RFC.`6066`.TrustedAuthority.DistinguishedName {
    @frozen public enum Error: Swift.Error, Equatable {
        case empty

        case tooLong(_ length: Int)
    }
}

extension IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "TLS trusted_ca_keys DistinguishedName cannot be empty"

        case .tooLong(let length):
            return "TLS trusted_ca_keys DistinguishedName too long: \(length) bytes (max 65535)"
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error: Swift.Hashable {}
