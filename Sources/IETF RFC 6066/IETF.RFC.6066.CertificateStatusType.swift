extension IETF.RFC.`6066` {
    @frozen public struct CertificateStatusType: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatusType: CustomStringConvertible {
    public var description: String {
        switch rawValue {
        case 1: return "ocsp"
        default: return "certificate_status_type(\(rawValue))"
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatusType {

    public static let ocsp = Self(__unchecked: (), rawValue: 1)
}

extension IETF.RFC.`6066`.CertificateStatusType {
    var byte: Byte { Byte(rawValue) }
}
