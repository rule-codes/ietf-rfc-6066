extension IETF.RFC.`6066`.ClientCertificateURL {
    @frozen public enum Error: Swift.Error, Equatable {
        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.ClientCertificateURL.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .trailingData(let remaining):
            return "TLS client_certificate_url body must be empty, found \(remaining) bytes"
        }
    }
}

extension IETF.RFC.`6066`.ClientCertificateURL.Error: Swift.Hashable {}
