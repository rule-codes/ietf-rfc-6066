#if Byte
    internal import Byte
    public import IETF_RFC_6066

    extension IETF.RFC.`6066`.CertificateStatus {
        @_disfavoredOverload
        public init(response: [UInt8]) throws(Error) {
            try self.init(response: response.map(Byte.init(bitPattern:)))
        }
    }
#endif
