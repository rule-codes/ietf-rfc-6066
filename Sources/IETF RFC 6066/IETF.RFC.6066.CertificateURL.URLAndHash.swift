public import Binary

extension IETF.RFC.`6066`.CertificateURL {
    @frozen public struct URLAndHash: Sendable, Hashable {
        public let url: [Byte]

        public let sha1Hash: IETF.RFC.`6066`.SHA1Hash

        init(__unchecked: Void, url: [Byte], sha1Hash: IETF.RFC.`6066`.SHA1Hash) {
            self.url = url
            self.sha1Hash = sha1Hash
        }

        public init(url: [Byte], sha1Hash: IETF.RFC.`6066`.SHA1Hash) throws(Error) {
            guard !url.isEmpty else {
                throw Error.emptyURL
            }
            guard url.count <= 65535 else {
                throw Error.urlTooLong(url.count)
            }
            self.init(__unchecked: (), url: url, sha1Hash: sha1Hash)
        }
    }
}

extension IETF.RFC.`6066`.CertificateURL.URLAndHash {
    public static let padding: Byte = Byte(0x01)
}

extension IETF.RFC.`6066`.CertificateURL.URLAndHash: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`6066`.Wire.appendVector16(value.url, into: &buffer)
        buffer.append(Self.padding)
        IETF.RFC.`6066`.SHA1Hash.serialize(value.sha1Hash, into: &buffer)
    }
}

extension IETF.RFC.`6066`.Wire.Reader {
    mutating func urlAndHashFields() throws(IETF.RFC.`6066`.Wire.Error)
        -> (url: [Byte], padding: UInt8, sha1Hash: IETF.RFC.`6066`.SHA1Hash)
    {
        let url = try vector16()
        let padding = try byte()
        let sha1Hash = try IETF.RFC.`6066`.SHA1Hash(reading: &self)
        return (url, padding, sha1Hash)
    }
}
