import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ClientCertificateURL Tests` {}

extension `IETF.RFC.6066.ClientCertificateURL Tests` {
    @Suite struct Unit {
        @Test
        func `Serializes to an empty body`() throws {
            let value = IETF.RFC.`6066`.ClientCertificateURL()
            #expect(value.bytes.isEmpty)
            #expect(try value.extensionData.type == IETF.RFC.`6066`.ExtensionType.clientCertificateURL)
            #expect(try value.extensionData.data.isEmpty)
        }

        @Test
        func `Round-trips`() throws {
            let value = IETF.RFC.`6066`.ClientCertificateURL()
            #expect(try IETF.RFC.`6066`.ClientCertificateURL(binary: value.bytes) == value)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects a non-empty body`() {
            let bytes: [Byte] = [Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.ClientCertificateURL.Error.trailingData(1)) {
                try IETF.RFC.`6066`.ClientCertificateURL(binary: bytes)
            }
        }
    }
}
