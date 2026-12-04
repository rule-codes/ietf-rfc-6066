#if Byte
    internal import Byte
    public import IETF_RFC_6066

    extension IETF.RFC.`6066`.Host.Name {
        /// Stdlib-interop forwarder: construction from `[UInt8]` rawValue.
        @_disfavoredOverload
        public init(rawValue: [UInt8]) throws(Error) {
            try self.init(rawValue: rawValue.map(Byte.init(bitPattern:)))
        }
    }
#endif
