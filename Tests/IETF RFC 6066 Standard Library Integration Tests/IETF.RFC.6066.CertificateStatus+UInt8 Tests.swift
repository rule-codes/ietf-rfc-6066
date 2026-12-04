#if Byte
    import IETF_RFC_6066
    import IETF_RFC_6066_Standard_Library_Integration
    import Testing

    enum `IETF.RFC.6066.CertificateStatus Tests` {}

    extension `IETF.RFC.6066.CertificateStatus Tests` {
        @Suite struct Integration {
            @Test
            func `forwarder constructs from UInt8 bytes`() throws {
                let uint8Bytes: [UInt8] = [0xDE, 0xAD, 0xBE, 0xEF]
                let status = try IETF.RFC.`6066`.CertificateStatus(response: uint8Bytes)
                #expect(status.response.count == 4)
                #expect(status.statusType == .ocsp)
            }

            @Test
            func `forwarder rejects empty UInt8 bytes`() {
                let uint8Bytes: [UInt8] = []
                #expect(throws: IETF.RFC.`6066`.CertificateStatus.Error.emptyResponse) {
                    try IETF.RFC.`6066`.CertificateStatus(response: uint8Bytes)
                }
            }
        }
    }
#endif
