import Binary
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ServerName Tests` {}

extension `IETF.RFC.6066.ServerName Tests` {
    @Suite struct Unit {
        @Test
        func `Reports host_name as its name type`() throws {
            let serverName = IETF.RFC.`6066`.ServerName(hostName: try IETF.RFC.`6066`.Host.Name("example.com"))
            #expect(serverName.nameType == .hostName)
            #expect(serverName.nameType.rawValue == 0)
        }

        @Test
        func `Serializes name_type then host name`() throws {
            let serverName = IETF.RFC.`6066`.ServerName(hostName: try IETF.RFC.`6066`.Host.Name("example.com"))

            var buffer: [Byte] = []
            IETF.RFC.`6066`.ServerName.serialize(serverName, into: &buffer)

            let expected: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x0B)] + `IETF.RFC.6066.ServerNameList Tests`.exampleCom
            #expect(buffer == expected)
        }

        @Test
        func `Round-trips`() throws {
            let serverName = IETF.RFC.`6066`.ServerName(hostName: try IETF.RFC.`6066`.Host.Name("example.com"))
            #expect(try IETF.RFC.`6066`.ServerName(binary: serverName.bytes) == serverName)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects unknown name_type`() {
            // name_type = 1 (undefined), then a 1-byte name.
            let bytes: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x01), Byte(0x61)]
            #expect(throws: IETF.RFC.`6066`.ServerName.Error.unknownNameType(1)) {
                try IETF.RFC.`6066`.ServerName(binary: bytes)
            }
        }
    }
}
