extension IETF.RFC.`6066`.CertificateURL.URLAndHash {
    @frozen public enum Error: Swift.Error, Equatable {
        case emptyURL

        case urlTooLong(_ length: Int)
    }
}

extension IETF.RFC.`6066`.CertificateURL.URLAndHash.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .emptyURL:
            return "TLS CertificateURL url cannot be empty"

        case .urlTooLong(let length):
            return "TLS CertificateURL url too long: \(length) bytes (max 65535)"
        }
    }
}

extension IETF.RFC.`6066`.CertificateURL.URLAndHash.Error: Swift.Hashable {}
