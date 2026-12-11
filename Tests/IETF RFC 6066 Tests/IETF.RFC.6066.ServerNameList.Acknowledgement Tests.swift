import Binary
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ServerNameList.Acknowledgement Tests` {}

extension `IETF.RFC.6066.ServerNameList.Acknowledgement Tests` {
    @Suite struct Unit {
        @Test
        func `Serializes to an empty body`() {
            let ack = IETF.RFC.`6066`.ServerNameList.Acknowledgement()
            #expect(ack.bytes.isEmpty)
        }

        @Test
        func `Wraps into an empty RFC 8446 extension envelope`() throws {
            let ext = try IETF.RFC.`6066`.ServerNameList.Acknowledgement().extensionData
            #expect(ext.type == .serverName)
            #expect(ext.data.isEmpty)

            let expected: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x00), Byte(0x00)]
            #expect(ext.bytes == expected)
        }

        @Test
        func `Round-trips`() throws {
            let ack = IETF.RFC.`6066`.ServerNameList.Acknowledgement()
            #expect(try IETF.RFC.`6066`.ServerNameList.Acknowledgement(binary: ack.bytes) == ack)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects a non-empty body`() {
            let bytes: [Byte] = [Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.ServerNameList.Acknowledgement.Error.trailingData(1)) {
                try IETF.RFC.`6066`.ServerNameList.Acknowledgement(binary: bytes)
            }
        }
    }
}
