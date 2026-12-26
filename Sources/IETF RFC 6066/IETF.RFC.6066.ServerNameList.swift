public import Binary
public import IETF_RFC_9846

extension IETF.RFC.`6066` {
    @frozen public struct ServerNameList: Hashable {
        public let serverNameList: [ServerName]

        init(__unchecked: Void, serverNameList: [ServerName]) {
            self.serverNameList = serverNameList
        }
    }
}

extension IETF.RFC.`6066`.ServerNameList {
    public var hostName: IETF.RFC.`6066`.Host.Name? {
        serverNameList.first { $0.nameType == .hostName }?.hostName
    }

    public static let extensionType: IETF.RFC.`9846`.ExtensionType = .serverName

    public var extensionData: IETF.RFC.`9846`.Extension.Data {
        get throws(IETF.RFC.`9846`.Extension.Data.Error) {
            try IETF.RFC.`9846`.Extension.Data(type: Self.extensionType, data: self.bytes)
        }
    }
}

extension IETF.RFC.`6066`.ServerNameList {
    public init(serverNameList: [IETF.RFC.`6066`.ServerName]) throws(Error) {
        guard let first = serverNameList.first else {
            throw Error.empty
        }
        guard serverNameList.count == 1 else {
            throw Error.duplicateNameType(serverNameList[1].nameType)
        }
        let length = 1 + first.hostName.encodedLength
        guard length <= 65535 else {
            throw Error.listTooLong(length)
        }
        self.init(__unchecked: (), serverNameList: serverNameList)
    }

    public init(hostName: IETF.RFC.`6066`.Host.Name) throws(Error) {
        let length = 1 + hostName.encodedLength
        guard length <= 65535 else {
            throw Error.listTooLong(length)
        }
        self.init(__unchecked: (), serverNameList: [IETF.RFC.`6066`.ServerName(hostName: hostName)])
    }
}

extension IETF.RFC.`6066`.ServerNameList: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let length = value.serverNameList.reduce(0) { $0 + 1 + $1.hostName.encodedLength }
        if buffer.isEmpty { buffer.reserveCapacity(2 + length) }
        UInt16(length).bytes(into: &buffer, endianness: .big)
        for serverName in value.serverNameList {
            IETF.RFC.`6066`.ServerName.serialize(serverName, into: &buffer)
        }
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        try self.init(binary: bytes, unknownNameTypes: .refused)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes, unknownNameTypes: UnknownNameTypes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))
        let block: [Byte]
        do throws(IETF.RFC.`6066`.Wire.Error) {
            block = try reader.vector16()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }

        var sub = IETF.RFC.`6066`.Wire.Reader(block)
        var serverNames: [IETF.RFC.`6066`.ServerName] = []
        while !sub.isAtEnd {
            let fields: (nameType: UInt8, name: [Byte])
            do throws(IETF.RFC.`6066`.Wire.Error) {
                fields = try sub.serverNameFields()
            } catch {
                switch error {
                case .trailingData(let remaining): throw .trailingData(remaining)
                case .truncated, .lengthOverflow: throw .truncated
                }
            }
            if unknownNameTypes == .skipped, fields.nameType != IETF.RFC.`6066`.ServerName.NameType.hostName.rawValue {
                continue
            }
            do throws(IETF.RFC.`6066`.ServerName.Error) {
                serverNames.append(try IETF.RFC.`6066`.ServerName(nameType: fields.nameType, name: fields.name))
            } catch {
                switch error {
                case .unknownNameType(let rawValue): throw .unknownNameType(rawValue)
                case .invalidHostName(let hostNameError): throw .invalidHostName(hostNameError)
                case .truncated: throw .truncated
                case .trailingData(let remaining): throw .trailingData(remaining)
                }
            }
        }
        try self.init(serverNameList: serverNames)
    }
}
