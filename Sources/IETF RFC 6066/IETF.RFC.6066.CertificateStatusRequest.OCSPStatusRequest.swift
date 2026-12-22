public import Binary

extension IETF.RFC.`6066`.CertificateStatusRequest {
    @frozen public struct OCSPStatusRequest: Sendable, Hashable {
        public let responderIDList: [[Byte]]

        public let requestExtensions: [Byte]

        init(__unchecked: Void, responderIDList: [[Byte]], requestExtensions: [Byte]) {
            self.responderIDList = responderIDList
            self.requestExtensions = requestExtensions
        }

        public init() {
            self.init(__unchecked: (), responderIDList: [], requestExtensions: [])
        }

        public init(responderIDList: [[Byte]], requestExtensions: [Byte] = []) throws(Error) {
            var listLength = 0
            for responderID in responderIDList {
                guard !responderID.isEmpty else {
                    throw Error.emptyResponderID
                }
                guard responderID.count <= 65535 else {
                    throw Error.responderIDTooLong(responderID.count)
                }
                listLength += 2 + responderID.count
            }
            guard listLength <= 65535 else {
                throw Error.responderIDListTooLong(listLength)
            }
            guard requestExtensions.count <= 65535 else {
                throw Error.requestExtensionsTooLong(requestExtensions.count)
            }
            self.init(
                __unchecked: (),
                responderIDList: responderIDList,
                requestExtensions: requestExtensions
            )
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let listLength = value.responderIDList.reduce(0) { $0 + 2 + $1.count }
        UInt16(listLength).bytes(into: &buffer, endianness: .big)
        for responderID in value.responderIDList {
            IETF.RFC.`6066`.Wire.appendVector16(responderID, into: &buffer)
        }
        IETF.RFC.`6066`.Wire.appendVector16(value.requestExtensions, into: &buffer)
    }
}

extension IETF.RFC.`6066`.Wire.Reader {
    mutating func ocspStatusRequestFields() throws(IETF.RFC.`6066`.Wire.Error)
        -> (responderIDList: [[Byte]], requestExtensions: [Byte])
    {
        let block = try vector16()
        var sub = IETF.RFC.`6066`.Wire.Reader(block)
        var responderIDList: [[Byte]] = []
        while !sub.isAtEnd {
            responderIDList.append(try sub.vector16())
        }
        let requestExtensions = try vector16()
        return (responderIDList, requestExtensions)
    }
}
