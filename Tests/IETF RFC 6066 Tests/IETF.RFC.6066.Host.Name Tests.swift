import Binary
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.Host.Name Tests` {}

extension `IETF.RFC.6066.Host.Name Tests` {
    @Suite struct Unit {
        @Test
        func `Creates from string`() throws {
            let hostName = try IETF.RFC.`6066`.Host.Name("example.com")
            #expect(hostName.description == "example.com")
            #expect(hostName.rawValue == `IETF.RFC.6066.ServerNameList Tests`.exampleCom)
        }

        @Test
        func `Serializes as a uint16-length-prefixed vector`() throws {
            let hostName = try IETF.RFC.`6066`.Host.Name("example.com")

            var buffer: [Byte] = []
            IETF.RFC.`6066`.Host.Name.serialize(hostName, into: &buffer)

            let expected: [Byte] = [Byte(0x00), Byte(0x0B)] + `IETF.RFC.6066.ServerNameList Tests`.exampleCom
            #expect(buffer == expected)
        }

        @Test
        func `Round-trips`() throws {
            let hostName = try IETF.RFC.`6066`.Host.Name("example.com")
            #expect(try IETF.RFC.`6066`.Host.Name(binary: hostName.bytes) == hostName)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects empty host name`() {
            let empty: [Byte] = []
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.empty) {
                try IETF.RFC.`6066`.Host.Name(rawValue: empty)
            }
        }

        @Test
        func `Rejects trailing dot`() {
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.trailingDot) {
                try IETF.RFC.`6066`.Host.Name("example.com.")
            }
        }

        @Test
        func `Rejects non-ASCII bytes`() {
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.nonASCII) {
                try IETF.RFC.`6066`.Host.Name("exämple.com")
            }
        }

        @Test
        func `Host name is bounded at 65535 bytes`() throws {
            let largest = try IETF.RFC.`6066`.Host.Name(rawValue: Array(repeating: Byte(0x61), count: 65535))
            #expect(largest.bytes.prefix(2) == [Byte(0xFF), Byte(0xFF)])
            #expect(try IETF.RFC.`6066`.Host.Name(binary: largest.bytes) == largest)

            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.tooLong(65536)) {
                try IETF.RFC.`6066`.Host.Name(rawValue: Array(repeating: Byte(0x61), count: 65536))
            }
        }

        @Test
        func `Rejects a truncated host name`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x02), Byte(0x61)]
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.truncated) {
                try IETF.RFC.`6066`.Host.Name(binary: bytes)
            }
        }

        @Test
        func `Rejects trailing bytes`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x01), Byte(0x61), Byte(0x62)]
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.trailingData(1)) {
                try IETF.RFC.`6066`.Host.Name(binary: bytes)
            }
        }
    }
}
