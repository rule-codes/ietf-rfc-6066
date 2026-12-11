public import Binary
public import IETF_RFC_8446

extension IETF.RFC.`6066` {
    @frozen public struct ServerNameList: Sendable, Hashable {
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

    public static let extensionType: IETF.RFC.`8446`.ExtensionType = .serverName

    public var extensionData: IETF.RFC.`8446`.Extension.Data {
        get throws(IETF.RFC.`8446`.Extension.Data.Error) {
            try IETF.RFC.`8446`.Extension.Data(type: Self.extensionType, data: self.bytes)
        }
    }
}

extension IETF.RFC.`6066`.ServerNameList {
    public init(serverNameList: [IETF.RFC.`6066`.ServerName]) throws(Error) {
        guard !serverNameList.isEmpty else {
            throw Error.empty
        }
        var seen: Set<IETF.RFC.`6066`.ServerName.NameType> = []
        var length = 0
        for serverName in serverNameList {
            guard seen.insert(serverName.nameType).inserted else {
                throw Error.duplicateNameType(serverName.nameType)
            }
            length += 1 + serverName.hostName.encodedLength
        }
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
        var block: [Byte] = []
        for serverName in value.serverNameList {
            IETF.RFC.`6066`.ServerName.serialize(serverName, into: &block)
        }
        IETF.RFC.`6066`.Wire.appendVector16(block, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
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
