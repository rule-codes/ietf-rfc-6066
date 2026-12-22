extension IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest {
    @frozen public enum Error: Swift.Error, Equatable {
        case emptyResponderID

        case responderIDTooLong(_ length: Int)

        case responderIDListTooLong(_ length: Int)

        case requestExtensionsTooLong(_ length: Int)
    }
}

extension IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .emptyResponderID:
            return "TLS OCSPStatusRequest ResponderID cannot be empty"

        case .responderIDTooLong(let length):
            return "TLS OCSPStatusRequest ResponderID too long: \(length) bytes (max 65535)"

        case .responderIDListTooLong(let length):
            return "TLS OCSPStatusRequest responder_id_list too long: \(length) bytes (max 65535)"

        case .requestExtensionsTooLong(let length):
            return "TLS OCSPStatusRequest request_extensions too long: \(length) bytes (max 65535)"
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error: Swift.Hashable {}
