public import Binary

extension IETF.RFC.`6066`.Host {
    @frozen public struct Name: Sendable, Hashable {
        public let rawValue: [Byte]

        init(__unchecked: Void, rawValue: [Byte]) {
            self.rawValue = rawValue
        }

        public init(rawValue: [Byte]) throws(Error) {
            guard !rawValue.isEmpty else {
                throw Error.empty
            }
            guard rawValue.count <= 65535 else {
                throw Error.tooLong(rawValue.count)
            }
            guard !rawValue.contains(where: { $0.bitPattern > 0x7F }) else {
                throw Error.nonASCII
            }
            guard rawValue.last != Byte(0x2E) else {
                throw Error.trailingDot
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }

        public init(_ string: some StringProtocol) throws(Error) {
            try self.init(rawValue: string.utf8.map(Byte.init(bitPattern:)))
        }
    }
}

extension IETF.RFC.`6066`.Host.Name {
    var encodedLength: Int {
        2 + rawValue.count
    }
}

extension IETF.RFC.`6066`.Host.Name: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ hostName: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`6066`.Wire.appendVector16(hostName.rawValue, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))
        let raw: [Byte]
        do throws(IETF.RFC.`6066`.Wire.Error) {
            raw = try reader.vector16()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }
        try self.init(rawValue: raw)
    }
}

extension IETF.RFC.`6066`.Host.Name: CustomStringConvertible {
    public var description: String {
        String(decoding: rawValue, as: UTF8.self)
    }
}
