public import Binary

extension IETF.RFC.`6066` {
    @frozen public struct ServerName: Hashable {
        public let hostName: Host.Name

        public init(hostName: Host.Name) {
            self.hostName = hostName
        }
    }
}

extension IETF.RFC.`6066`.ServerName {
    public var nameType: NameType { .hostName }
}

extension IETF.RFC.`6066`.ServerName: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ serverName: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        if buffer.isEmpty { buffer.reserveCapacity(1 + serverName.hostName.encodedLength) }
        buffer.append(serverName.nameType.byte)
        IETF.RFC.`6066`.Host.Name.serialize(serverName.hostName, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))
        let fields: (nameType: UInt8, name: [Byte])
        do throws(IETF.RFC.`6066`.Wire.Error) {
            fields = try reader.serverNameFields()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }
        try self.init(nameType: fields.nameType, name: fields.name)
    }

    init(nameType: UInt8, name: [Byte]) throws(Error) {
        guard nameType == IETF.RFC.`6066`.ServerName.NameType.hostName.rawValue else {
            throw .unknownNameType(nameType)
        }
        let hostName: IETF.RFC.`6066`.Host.Name
        do throws(IETF.RFC.`6066`.Host.Name.Error) {
            hostName = try IETF.RFC.`6066`.Host.Name(rawValue: name)
        } catch {
            throw .invalidHostName(error)
        }
        self.init(hostName: hostName)
    }
}

extension IETF.RFC.`6066`.Wire.Reader {
    mutating func serverNameFields() throws(IETF.RFC.`6066`.Wire.Error) -> (nameType: UInt8, name: [Byte]) {
        let nameType = try byte()
        let name = try vector16()
        return (nameType, name)
    }
}
