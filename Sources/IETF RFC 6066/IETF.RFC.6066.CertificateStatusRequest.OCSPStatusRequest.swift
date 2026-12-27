public import Binary

extension IETF.RFC.`6066`.CertificateStatusRequest {
    @frozen public struct OCSPStatusRequest: Hashable {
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
                listLength = IETF.RFC.`6066`.Wire.sum(listLength, 2 + responderID.count)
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
        let listLength = IETF.RFC.`6066`.Wire.length(of: value.responderIDList) { 2 + $0.count }
        IETF.RFC.`6066`.Wire.appendLength16(listLength, into: &buffer)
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
        let length = Int(try uint16())
        let end = remaining &- length
        var responderIDList: [[Byte]] = []
        while remaining > end {
            let responderID = try vector16()
            guard remaining >= end else { throw .truncated }
            responderIDList.append(responderID)
        }
        let requestExtensions = try vector16()
        return (responderIDList, requestExtensions)
    }
}
