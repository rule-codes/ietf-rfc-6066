import Binary
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ServerNameList Tests` {}

extension `IETF.RFC.6066.ServerNameList Tests` {
    static let exampleCom: [Byte] = [Byte(0x65), Byte(0x78), Byte(0x61), Byte(0x6D), Byte(0x70), Byte(0x6C), Byte(0x65), Byte(0x2E), Byte(0x63), Byte(0x6F), Byte(0x6D)]

    static let body: [Byte] = [Byte(0x00), Byte(0x0E), Byte(0x00), Byte(0x00), Byte(0x0B)] + exampleCom
}

extension `IETF.RFC.6066.ServerNameList Tests` {
    @Suite struct Unit {
        @Test
        func `Serializes the RFC 6066 §3 body byte-for-byte`() throws {
            let list = try IETF.RFC.`6066`.ServerNameList(hostName: IETF.RFC.`6066`.Host.Name("example.com"))

            #expect(list.bytes == `IETF.RFC.6066.ServerNameList Tests`.body)
            #expect(list.bytes.count == 16)
        }

        @Test
        func `Wraps into an RFC 9846 extension envelope`() throws {
            let list = try IETF.RFC.`6066`.ServerNameList(hostName: IETF.RFC.`6066`.Host.Name("example.com"))
            let ext = try list.extensionData

            #expect(ext.type == .serverName)
            #expect(ext.type.rawValue == 0)
            #expect(ext.data == `IETF.RFC.6066.ServerNameList Tests`.body)

            let expected: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x00), Byte(0x10)] + `IETF.RFC.6066.ServerNameList Tests`.body
            #expect(ext.bytes == expected)
        }

        @Test
        func `Round-trips`() throws {
            let list = try IETF.RFC.`6066`.ServerNameList(hostName: IETF.RFC.`6066`.Host.Name("example.com"))
            #expect(try IETF.RFC.`6066`.ServerNameList(binary: list.bytes) == list)
        }

        @Test
        func `Parses the reference body`() throws {
            let list = try IETF.RFC.`6066`.ServerNameList(binary: `IETF.RFC.6066.ServerNameList Tests`.body)
            #expect(list.serverNameList.count == 1)
            #expect(list.hostName?.description == "example.com")
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `List encoding is bounded at 65535 bytes`() throws {
            let largest = try IETF.RFC.`6066`.Host.Name(rawValue: Array(repeating: Byte(0x61), count: 65532))
            let list = try IETF.RFC.`6066`.ServerNameList(hostName: largest)
            #expect(list.bytes.count == 2 + 65535)
            #expect(try IETF.RFC.`6066`.ServerNameList(binary: list.bytes) == list)

            let tooLarge = try IETF.RFC.`6066`.Host.Name(rawValue: Array(repeating: Byte(0x61), count: 65533))
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.listTooLong(65536)) {
                try IETF.RFC.`6066`.ServerNameList(hostName: tooLarge)
            }
        }

        @Test
        func `Rejects an empty list`() {
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.empty) {
                try IETF.RFC.`6066`.ServerNameList(serverNameList: [])
            }
            let zeroLength: [Byte] = [Byte(0x00), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.empty) {
                try IETF.RFC.`6066`.ServerNameList(binary: zeroLength)
            }
        }

        @Test
        func `Rejects duplicate name types`() throws {
            let entry = IETF.RFC.`6066`.ServerName(hostName: try IETF.RFC.`6066`.Host.Name("example.com"))
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.duplicateNameType(.hostName)) {
                try IETF.RFC.`6066`.ServerNameList(serverNameList: [entry, entry])
            }
        }

        @Test
        func `Rejects an unknown name_type on the wire`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x04), Byte(0x01), Byte(0x00), Byte(0x01), Byte(0x61)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.unknownNameType(1)) {
                try IETF.RFC.`6066`.ServerNameList(binary: bytes)
            }
        }

        @Test
        func `Skips an unknown name_type when asked, and keeps the host name after it`() throws {
            let unknown: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x01), Byte(0x61)]
            let hostName = Array(`IETF.RFC.6066.ServerNameList Tests`.body.dropFirst(2))
            let bytes: [Byte] = [Byte(0x00), Byte(0x12)] + unknown + hostName
            let list = try IETF.RFC.`6066`.ServerNameList(binary: bytes, unknownNameTypes: .skipped)
            #expect(list.hostName?.rawValue == `IETF.RFC.6066.ServerNameList Tests`.exampleCom)
        }

        @Test
        func `Refuses a list of unknown name types alone as empty`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x04), Byte(0x01), Byte(0x00), Byte(0x01), Byte(0x61)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.empty) {
                try IETF.RFC.`6066`.ServerNameList(binary: bytes, unknownNameTypes: .skipped)
            }
        }

        @Test
        func `Rejects a truncated body`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x0E), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.truncated) {
                try IETF.RFC.`6066`.ServerNameList(binary: bytes)
            }
        }

        @Test
        func `Rejects trailing bytes`() {
            let bytes: [Byte] = `IETF.RFC.6066.ServerNameList Tests`.body + [Byte(0xFF)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.trailingData(1)) {
                try IETF.RFC.`6066`.ServerNameList(binary: bytes)
            }
        }

        @Test
        func `A list of one name is bounded at 65535 bytes`() throws {
            let tooLarge = IETF.RFC.`6066`.ServerName(hostName: try IETF.RFC.`6066`.Host.Name(rawValue: Array(repeating: Byte(0x61), count: 65533)))
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.listTooLong(65536)) {
                try IETF.RFC.`6066`.ServerNameList(serverNameList: [tooLarge])
            }
        }

        @Test
        func `Rejects an entry cut off by the end of the list`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x04), Byte(0x00), Byte(0x00), Byte(0x02), Byte(0x61)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.truncated) {
                try IETF.RFC.`6066`.ServerNameList(binary: bytes)
            }
        }

        @Test
        func `Rejects an invalid host name on the wire`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x04), Byte(0x00), Byte(0x00), Byte(0x01), Byte(0x2E)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Error.invalidHostName(.trailingDot)) {
                try IETF.RFC.`6066`.ServerNameList(binary: bytes)
            }
        }
    }
}
