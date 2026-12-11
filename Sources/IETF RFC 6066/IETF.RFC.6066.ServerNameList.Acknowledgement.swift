public import Binary
public import IETF_RFC_8446

extension IETF.RFC.`6066`.ServerNameList {
    @frozen public struct Acknowledgement: Sendable, Hashable {
        public init() {}
    }
}

extension IETF.RFC.`6066`.ServerNameList.Acknowledgement {
    public static let extensionType: IETF.RFC.`8446`.ExtensionType = .serverName

    public var extensionData: IETF.RFC.`8446`.Extension.Data {
        get throws(IETF.RFC.`8446`.Extension.Data.Error) {
            try IETF.RFC.`8446`.Extension.Data(type: Self.extensionType, data: [])
        }
    }
}

extension IETF.RFC.`6066`.ServerNameList.Acknowledgement: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        guard bytes.isEmpty else {
            throw Error.trailingData(bytes.count)
        }
        self.init()
    }
}
