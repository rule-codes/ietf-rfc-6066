extension IETF.RFC.`6066`.CertificateStatusRequest {
    @frozen public enum Error: Swift.Error, Equatable {
        case unsupportedStatusType(_ rawValue: UInt8)

        case invalidRequest(_ error: IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error)

        case truncated

        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.CertificateStatusRequest.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .unsupportedStatusType(let rawValue):
            return "TLS status_request has unsupported status_type \(rawValue) (only ocsp(1) is defined)"

        case .invalidRequest(let error):
            return "TLS status_request has an invalid OCSP request: \(error)"

        case .truncated:
            return "TLS status_request truncated"

        case .trailingData(let remaining):
            return "TLS status_request has \(remaining) trailing bytes"
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatusRequest.Error: Swift.Hashable {}
