import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.CertificateStatusRequest Tests` {}

extension `IETF.RFC.6066.CertificateStatusRequest Tests` {
    @Suite struct Unit {
        @Test
        func `Empty OCSP request serializes byte-for-byte`() throws {
            let request = IETF.RFC.`6066`.CertificateStatusRequest()
            let expected: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x00), Byte(0x00), Byte(0x00)]

            #expect(request.bytes == expected)
            #expect(request.statusType == .ocsp)
            #expect(try request.extensionData.type == .statusRequest)
        }

        @Test
        func `Populated OCSP request serializes byte-for-byte`() throws {
            let responderID: [Byte] = [Byte(0xAA), Byte(0xBB)]
            let requestExtensions: [Byte] = [Byte(0xCC)]
            let request = IETF.RFC.`6066`.CertificateStatusRequest(
                request: try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                    responderIDList: [responderID],
                    requestExtensions: requestExtensions
                )
            )

            let expected: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x04), Byte(0x00), Byte(0x02), Byte(0xAA), Byte(0xBB), Byte(0x00), Byte(0x01), Byte(0xCC)]
            #expect(request.bytes == expected)
        }

        @Test
        func `Round-trips`() throws {
            let request = IETF.RFC.`6066`.CertificateStatusRequest(
                request: try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                    responderIDList: [[Byte(0xAA), Byte(0xBB)], [Byte(0x01)]],
                    requestExtensions: [Byte(0xCC), Byte(0xDD)]
                )
            )
            #expect(try IETF.RFC.`6066`.CertificateStatusRequest(binary: request.bytes) == request)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects an unsupported status_type`() {
            let bytes: [Byte] = [Byte(0x02), Byte(0x00), Byte(0x00), Byte(0x00), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.unsupportedStatusType(2)) {
                try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes)
            }
        }

        @Test
        func `Rejects a truncated request`() {
            let bytes: [Byte] = [Byte(0x01), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.truncated) {
                try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes)
            }
        }

        @Test
        func `Rejects an empty ResponderID on construction`() {
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.emptyResponderID) {
                try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(responderIDList: [[]])
            }
        }

        @Test
        func `Rejects an empty ResponderID when decoding`() {
            let bytes: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x02), Byte(0x00), Byte(0x00), Byte(0x00), Byte(0x00)]
            #expect(
                throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.invalidRequest(.emptyResponderID)
            ) {
                try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes)
            }
        }

        @Test
        func `ResponderID is bounded at 65535 bytes`() throws {
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.responderIDTooLong(65536)) {
                try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                    responderIDList: [Array(repeating: Byte(0xAA), count: 65536)]
                )
            }
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.responderIDListTooLong(65537)) {
                try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                    responderIDList: [Array(repeating: Byte(0xAA), count: 65535)]
                )
            }
            let largest = try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                responderIDList: [Array(repeating: Byte(0xAA), count: 65533)]
            )
            let request = IETF.RFC.`6066`.CertificateStatusRequest(request: largest)
            #expect(try IETF.RFC.`6066`.CertificateStatusRequest(binary: request.bytes) == request)
        }

        @Test
        func `Request extensions are bounded at 65535 bytes`() throws {
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.requestExtensionsTooLong(65536)) {
                try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                    responderIDList: [],
                    requestExtensions: Array(repeating: Byte(0xCC), count: 65536)
                )
            }
            let largest = try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                responderIDList: [],
                requestExtensions: Array(repeating: Byte(0xCC), count: 65535)
            )
            let request = IETF.RFC.`6066`.CertificateStatusRequest(request: largest)
            #expect(try IETF.RFC.`6066`.CertificateStatusRequest(binary: request.bytes) == request)
        }

        @Test
        func `Rejects every truncation of a request`() {
            let bytes = IETF.RFC.`6066`.CertificateStatusRequest().bytes
            for count in bytes.indices {
                #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.truncated) {
                    try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes.prefix(count))
                }
            }
        }

        @Test
        func `Rejects a ResponderID that runs past the end of its list`() {
            let bytes: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x03), Byte(0x00), Byte(0x02), Byte(0xAA), Byte(0xBB), Byte(0x00), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.truncated) {
                try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes)
            }
        }

        @Test
        func `Rejects a responder_id_list longer than the message`() {
            let bytes: [Byte] = [Byte(0x01), Byte(0x00), Byte(0x04), Byte(0x00), Byte(0x01), Byte(0xAA)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.truncated) {
                try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes)
            }
        }

        @Test
        func `Rejects trailing bytes`() {
            let bytes = IETF.RFC.`6066`.CertificateStatusRequest().bytes + [Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateStatusRequest.Error.trailingData(1)) {
                try IETF.RFC.`6066`.CertificateStatusRequest(binary: bytes)
            }
        }
    }
}
