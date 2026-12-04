import Binary
import IETF_RFC_8446
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.CertificateStatus Tests` {}

extension `IETF.RFC.6066.CertificateStatus Tests` {
    @Suite struct Unit {
        @Test
        func `Serializes status_type and a uint24-prefixed OCSP response`() throws {
            let response: [Byte] = [Byte(0xDE), Byte(0xAD), Byte(0xBE), Byte(0xEF)]
            let status = try IETF.RFC.`6066`.CertificateStatus(response: response)

            let expected: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x00), Byte(0x04), Byte(0xDE), Byte(0xAD), Byte(0xBE), Byte(0xEF)]
            #expect(status.bytes == expected)
            #expect(status.statusType == .ocsp)
        }

        @Test
        func `Round-trips`() throws {
            let response: [Byte] = [Byte(0xDE), Byte(0xAD), Byte(0xBE), Byte(0xEF)]
            let status = try IETF.RFC.`6066`.CertificateStatus(response: response)
            #expect(try IETF.RFC.`6066`.CertificateStatus(binary: status.bytes) == status)
        }

        @Test
        func `Wraps into the TLS 1.3 status_request extension`() throws {
            // RFC 8446 §4.4.2.1 carries this structure as the CertificateEntry's
            // status_request extension_data.
            let status = try IETF.RFC.`6066`.CertificateStatus(response: [Byte(0xDE), Byte(0xAD)])
            let ext = try status.extensionData

            #expect(ext.type == .statusRequest)
            #expect(ext.data == status.bytes)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects an empty response`() {
            let empty: [Byte] = []
            #expect(throws: IETF.RFC.`6066`.CertificateStatus.Error.emptyResponse) {
                try IETF.RFC.`6066`.CertificateStatus(response: empty)
            }
        }

        @Test
        func `Rejects an unsupported status_type`() {
            let bytes: [Byte] = [Byte(0x02), Byte(0x00), Byte(0x00), Byte(0x01), Byte(0xFF)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatus.Error.unsupportedStatusType(2)) {
                try IETF.RFC.`6066`.CertificateStatus(binary: bytes)
            }
        }
    }
}
