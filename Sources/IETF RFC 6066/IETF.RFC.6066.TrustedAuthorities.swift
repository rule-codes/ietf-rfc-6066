public import Binary
public import IETF_RFC_8446

extension IETF.RFC.`6066` {
    @frozen public struct TrustedAuthorities: Sendable, Hashable {
        public let trustedAuthoritiesList: [TrustedAuthority]

        init(__unchecked: Void, trustedAuthoritiesList: [TrustedAuthority]) {
            self.trustedAuthoritiesList = trustedAuthoritiesList
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthorities {
    public init() {
        self.init(__unchecked: (), trustedAuthoritiesList: [])
    }

    public init(trustedAuthoritiesList: [IETF.RFC.`6066`.TrustedAuthority]) throws(Error) {
        let length = trustedAuthoritiesList.reduce(0) { $0 + $1.encodedLength }
        guard length <= 65535 else {
            throw Error.listTooLong(length)
        }
        self.init(__unchecked: (), trustedAuthoritiesList: trustedAuthoritiesList)
    }
}

extension IETF.RFC.`6066`.TrustedAuthorities {
    public static let extensionType: IETF.RFC.`8446`.ExtensionType = IETF.RFC.`6066`.ExtensionType.trustedCAKeys

    public var extensionData: IETF.RFC.`8446`.Extension.Data {
        get throws(IETF.RFC.`8446`.Extension.Data.Error) {
            try IETF.RFC.`8446`.Extension.Data(type: Self.extensionType, data: self.bytes)
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthorities: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let length = value.trustedAuthoritiesList.reduce(0) { $0 + $1.encodedLength }
        UInt16(length).bytes(into: &buffer, endianness: .big)
        for authority in value.trustedAuthoritiesList {
            IETF.RFC.`6066`.TrustedAuthority.serialize(authority, into: &buffer)
        }
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))
        let block: [Byte]
        do throws(IETF.RFC.`6066`.Wire.Error) {
            block = try reader.vector16()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }

        var sub = IETF.RFC.`6066`.Wire.Reader(block)
        var authorities: [IETF.RFC.`6066`.TrustedAuthority] = []
        while !sub.isAtEnd {
            let rawType: UInt8
            do throws(IETF.RFC.`6066`.Wire.Error) {
                rawType = try sub.byte()
            } catch {
                throw .truncated
            }

            switch rawType {
            case IETF.RFC.`6066`.TrustedAuthority.IdentifierType.preAgreed.rawValue:
                authorities.append(.preAgreed)

            case IETF.RFC.`6066`.TrustedAuthority.IdentifierType.keySHA1Hash.rawValue:
                let hash: IETF.RFC.`6066`.SHA1Hash
                do throws(IETF.RFC.`6066`.Wire.Error) {
                    hash = try IETF.RFC.`6066`.SHA1Hash(reading: &sub)
                } catch {
                    throw .truncated
                }
                authorities.append(.keySHA1Hash(hash))

            case IETF.RFC.`6066`.TrustedAuthority.IdentifierType.x509Name.rawValue:
                let distinguishedName: [Byte]
                do throws(IETF.RFC.`6066`.Wire.Error) {
                    distinguishedName = try sub.vector16()
                } catch {
                    throw .truncated
                }
                do throws(IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error) {
                    authorities.append(.x509Name(try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(rawValue: distinguishedName)))
                } catch {
                    throw .invalidDistinguishedName(error)
                }

            case IETF.RFC.`6066`.TrustedAuthority.IdentifierType.certSHA1Hash.rawValue:
                let hash: IETF.RFC.`6066`.SHA1Hash
                do throws(IETF.RFC.`6066`.Wire.Error) {
                    hash = try IETF.RFC.`6066`.SHA1Hash(reading: &sub)
                } catch {
                    throw .truncated
                }
                authorities.append(.certSHA1Hash(hash))

            default:
                throw .unknownIdentifierType(rawType)
            }
        }
        try self.init(trustedAuthoritiesList: authorities)
    }
}
