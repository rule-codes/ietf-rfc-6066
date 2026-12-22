extension IETF.RFC.`6066`.CertificateURL {
    @frozen public enum Error: Swift.Error, Equatable {
        case emptyList

        case listTooLong(_ length: Int)

        case invalidPadding(_ rawValue: UInt8)

        case invalidURLAndHash(_ error: IETF.RFC.`6066`.CertificateURL.URLAndHash.Error)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.CertificateURL.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .emptyList:
            return "TLS CertificateURL requires at least one url_and_hash entry"

        case .listTooLong(let length):
            return "TLS CertificateURL url_and_hash_list too long: \(length) bytes (max 65535)"

        case .invalidPadding(let rawValue):
            return "TLS CertificateURL padding byte must be 0x01, found \(rawValue)"

        case .invalidURLAndHash(let error):
            return "TLS CertificateURL has an invalid entry: \(error)"

        case .truncated:
            return "TLS CertificateURL truncated"

        case .trailingData(let remaining):
            return "TLS CertificateURL has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.CertificateURL.Error: Swift.Hashable {}
