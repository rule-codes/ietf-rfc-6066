public import Binary

extension IETF.RFC.`6066` {
    @frozen public enum TrustedAuthority: Sendable, Hashable {
        case preAgreed

        case keySHA1Hash(SHA1Hash)

        case x509Name(DistinguishedName)

        case certSHA1Hash(SHA1Hash)
    }
}

extension IETF.RFC.`6066`.TrustedAuthority {
    public var identifierType: IdentifierType {
        switch self {
        case .preAgreed: return .preAgreed
        case .keySHA1Hash: return .keySHA1Hash
        case .x509Name: return .x509Name
        case .certSHA1Hash: return .certSHA1Hash
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthority {
    var encodedLength: Int {
        switch self {
        case .preAgreed: return 1
        case .keySHA1Hash, .certSHA1Hash: return 1 + 20
        case .x509Name(let distinguishedName): return 1 + distinguishedName.encodedLength
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthority: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(value.identifierType.byte)
        switch value {
        case .preAgreed:
            break

        case .keySHA1Hash(let hash), .certSHA1Hash(let hash):
            IETF.RFC.`6066`.SHA1Hash.serialize(hash, into: &buffer)

        case .x509Name(let distinguishedName):
            DistinguishedName.serialize(distinguishedName, into: &buffer)
        }
    }
}
