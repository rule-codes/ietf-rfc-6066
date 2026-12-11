public import Binary

extension IETF.RFC.`6066` {
    @frozen public struct CertificateURL: Sendable, Hashable {
        public let type: CertChainType

        public let urlAndHashList: [URLAndHash]

        init(__unchecked: Void, type: CertChainType, urlAndHashList: [URLAndHash]) {
            self.type = type
            self.urlAndHashList = urlAndHashList
        }
    }
}

extension IETF.RFC.`6066`.CertificateURL {
    public init(type: CertChainType, urlAndHashList: [URLAndHash]) throws(Error) {
        guard !urlAndHashList.isEmpty else {
            throw Error.emptyList
        }
        let length = urlAndHashList.reduce(0) { $0 + 2 + $1.url.count + 1 + 20 }
        guard length <= 65535 else {
            throw Error.listTooLong(length)
        }
        self.init(__unchecked: (), type: type, urlAndHashList: urlAndHashList)
    }
}

extension IETF.RFC.`6066`.CertificateURL: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(value.type.byte)
        var block: [Byte] = []
        for urlAndHash in value.urlAndHashList {
            URLAndHash.serialize(urlAndHash, into: &block)
        }
        IETF.RFC.`6066`.Wire.appendVector16(block, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))

        let rawType: UInt8
        let block: [Byte]
        do throws(IETF.RFC.`6066`.Wire.Error) {
            rawType = try reader.byte()
            block = try reader.vector16()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }

        var sub = IETF.RFC.`6066`.Wire.Reader(block)
        var urlAndHashList: [URLAndHash] = []
        while !sub.isAtEnd {
            let fields: (url: [Byte], padding: UInt8, sha1Hash: IETF.RFC.`6066`.SHA1Hash)
            do throws(IETF.RFC.`6066`.Wire.Error) {
                fields = try sub.urlAndHashFields()
            } catch {
                switch error {
                case .trailingData(let remaining): throw .trailingData(remaining)
                case .truncated, .lengthOverflow: throw .truncated
                }
            }
            guard fields.padding == URLAndHash.padding.bitPattern else {
                throw .invalidPadding(fields.padding)
            }
            do throws(URLAndHash.Error) {
                urlAndHashList.append(try URLAndHash(url: fields.url, sha1Hash: fields.sha1Hash))
            } catch {
                throw .invalidURLAndHash(error)
            }
        }

        try self.init(
            type: IETF.RFC.`6066`.CertificateURL.CertChainType(rawValue: rawType),
            urlAndHashList: urlAndHashList
        )
    }
}
