#if Byte
    internal import Byte
    public import IETF_RFC_6066

    extension IETF.RFC.`6066`.CertificateURL.URLAndHash {
        @_disfavoredOverload
        public init(url: [UInt8], sha1Hash: IETF.RFC.`6066`.SHA1Hash) throws(Error) {
            try self.init(url: [Byte](bitPatterns: url), sha1Hash: sha1Hash)
        }
    }
#endif
