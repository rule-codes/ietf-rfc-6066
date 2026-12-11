public import Binary

extension IETF.RFC.`6066`.TrustedAuthority {
    @frozen public struct DistinguishedName: Sendable, Hashable {
        public let rawValue: [Byte]

        init(__unchecked: Void, rawValue: [Byte]) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6066`.TrustedAuthority.DistinguishedName {
    public init(rawValue: [Byte]) throws(Error) {
        guard !rawValue.isEmpty else {
            throw Error.empty
        }
        guard rawValue.count <= 65535 else {
            throw Error.tooLong(rawValue.count)
        }
        self.init(__unchecked: (), rawValue: rawValue)
    }
}

extension IETF.RFC.`6066`.TrustedAuthority.DistinguishedName {
    var encodedLength: Int {
        2 + rawValue.count
    }

    static func serialize<Buffer: RangeReplaceableCollection>(
        _ distinguishedName: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`6066`.Wire.appendVector16(distinguishedName.rawValue, into: &buffer)
    }
}
