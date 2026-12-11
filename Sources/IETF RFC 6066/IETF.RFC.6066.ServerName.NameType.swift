extension IETF.RFC.`6066`.ServerName {
    @frozen public struct NameType: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6066`.ServerName.NameType: CustomStringConvertible {
    public var description: String {
        switch rawValue {
        case 0: return "host_name"
        default: return "name_type(\(rawValue))"
        }
    }
}

extension IETF.RFC.`6066`.ServerName.NameType {

    public static let hostName = Self(__unchecked: (), rawValue: 0)
}

extension IETF.RFC.`6066`.ServerName.NameType {
    var byte: Byte { Byte(rawValue) }
}
