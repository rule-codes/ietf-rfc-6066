public import Binary

extension IETF.RFC.`6066` {
    @frozen public struct SHA1Hash: Sendable, Hashable {
        public let rawValue: [Byte]

        init(__unchecked: Void, rawValue: [Byte]) {
            self.rawValue = rawValue
        }

        public init(rawValue: [Byte]) throws(Error) {
            guard rawValue.count == 20 else {
                throw Error.invalidLength(rawValue.count)
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`6066`.SHA1Hash {
    init(reading reader: inout IETF.RFC.`6066`.Wire.Reader) throws(IETF.RFC.`6066`.Wire.Error) {
        self.init(__unchecked: (), rawValue: try reader.take(20))
    }
}

extension IETF.RFC.`6066`.SHA1Hash: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ hash: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: hash.rawValue)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        try self.init(rawValue: Array(bytes))
    }
}
