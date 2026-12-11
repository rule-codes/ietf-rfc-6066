extension IETF.RFC.`6066`.TrustedAuthority {
    @frozen public struct IdentifierType: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthority.IdentifierType: CustomStringConvertible {
    public var description: String {
        switch rawValue {
        case 0: return "pre_agreed"
        case 1: return "key_sha1_hash"
        case 2: return "x509_name"
        case 3: return "cert_sha1_hash"
        default: return "identifier_type(\(rawValue))"
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthority.IdentifierType {

    public static let preAgreed = Self(__unchecked: (), rawValue: 0)

    public static let keySHA1Hash = Self(__unchecked: (), rawValue: 1)

    public static let x509Name = Self(__unchecked: (), rawValue: 2)

    public static let certSHA1Hash = Self(__unchecked: (), rawValue: 3)
}

extension IETF.RFC.`6066`.TrustedAuthority.IdentifierType {
    var byte: Byte { Byte(rawValue) }
}
