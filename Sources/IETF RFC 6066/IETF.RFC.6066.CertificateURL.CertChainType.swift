extension IETF.RFC.`6066`.CertificateURL {
    @frozen public struct CertChainType: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6066`.CertificateURL.CertChainType: CustomStringConvertible {
    public var description: String {
        switch rawValue {
        case 0: return "individual_certs"
        case 1: return "pkipath"
        default: return "cert_chain_type(\(rawValue))"
        }
    }
}

extension IETF.RFC.`6066`.CertificateURL.CertChainType {

    public static let individualCerts = Self(__unchecked: (), rawValue: 0)

    public static let pkipath = Self(__unchecked: (), rawValue: 1)
}

extension IETF.RFC.`6066`.CertificateURL.CertChainType {
    var byte: Byte { Byte(rawValue) }
}
