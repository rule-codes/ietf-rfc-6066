import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.HMAC.Truncated Tests` {}

extension `IETF.RFC.6066.HMAC.Truncated Tests` {
    @Suite struct Unit {
        @Test
        func `Serializes to an empty body`() throws {
            let value = IETF.RFC.`6066`.HMAC.Truncated()
            #expect(value.bytes.isEmpty)
            #expect(try value.extensionData.type == IETF.RFC.`6066`.ExtensionType.truncatedHMAC)
            #expect(try value.extensionData.data.isEmpty)
        }

        @Test
        func `Round-trips`() throws {
            let value = IETF.RFC.`6066`.HMAC.Truncated()
            #expect(try IETF.RFC.`6066`.HMAC.Truncated(binary: value.bytes) == value)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects a non-empty body`() {
            let bytes: [Byte] = [Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.HMAC.Truncated.Error.trailingData(1)) {
                try IETF.RFC.`6066`.HMAC.Truncated(binary: bytes)
            }
        }
    }
}
