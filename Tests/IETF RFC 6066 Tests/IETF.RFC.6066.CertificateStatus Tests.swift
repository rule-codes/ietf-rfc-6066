import Binary
import IETF_RFC_9846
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

        @Test
        func `OCSP response is bounded at 16777215 bytes`() throws {
            let largest = try IETF.RFC.`6066`.CertificateStatus(response: Array(repeating: Byte(0xDE), count: 0xFF_FFFF))
            #expect(largest.bytes.prefix(4) == [Byte(0x01), Byte(0xFF), Byte(0xFF), Byte(0xFF)])
            #expect(try IETF.RFC.`6066`.CertificateStatus(binary: largest.bytes) == largest)

            #expect(throws: IETF.RFC.`6066`.CertificateStatus.Error.responseTooLong(0x100_0000)) {
                try IETF.RFC.`6066`.CertificateStatus(response: Array(repeating: Byte(0xDE), count: 0x100_0000))
            }
        }

        @Test
        func `Rejects every truncation of a status`() throws {
            let bytes = try IETF.RFC.`6066`.CertificateStatus(response: [Byte(0xDE), Byte(0xAD)]).bytes
            for count in bytes.indices {
                #expect(throws: IETF.RFC.`6066`.CertificateStatus.Error.truncated) {
                    try IETF.RFC.`6066`.CertificateStatus(binary: bytes.prefix(count))
                }
            }
        }

        @Test
        func `Rejects trailing bytes`() throws {
            let bytes = try IETF.RFC.`6066`.CertificateStatus(response: [Byte(0xDE), Byte(0xAD)]).bytes + [Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatus.Error.trailingData(1)) {
                try IETF.RFC.`6066`.CertificateStatus(binary: bytes)
            }
        }
    }
}
