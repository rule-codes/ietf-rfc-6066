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
            // RFC 6066 §3: "represented as a byte string using ASCII encoding
            // without a trailing dot".
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.trailingDot) {
                try IETF.RFC.`6066`.Host.Name("example.com.")
            }
        }

        @Test
        func `Rejects non-ASCII bytes`() {
            // U+00E4 encodes as 0xC3 0xA4 in UTF-8 — internationalized names must
            // be A-label (Punycode) encoded before they reach HostName.
            #expect(throws: IETF.RFC.`6066`.Host.Name.Error.nonASCII) {
                try IETF.RFC.`6066`.Host.Name("exämple.com")
            }
        }
    }
}
