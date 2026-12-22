extension IETF.RFC.`6066`.CertificateStatus {
    @frozen public enum Error: Swift.Error, Equatable {
        case emptyResponse

        case responseTooLong(_ length: Int)

        case unsupportedStatusType(_ rawValue: UInt8)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.CertificateStatus.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .emptyResponse:
            return "TLS CertificateStatus OCSP response cannot be empty"

        case .responseTooLong(let length):
            return "TLS CertificateStatus OCSP response too long: \(length) bytes (max 16777215)"

        case .unsupportedStatusType(let rawValue):
            return "TLS CertificateStatus has unsupported status_type \(rawValue) (only ocsp(1) is defined)"

        case .truncated:
            return "TLS CertificateStatus truncated"

        case .trailingData(let remaining):
            return "TLS CertificateStatus has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatus.Error: Swift.Hashable {}
