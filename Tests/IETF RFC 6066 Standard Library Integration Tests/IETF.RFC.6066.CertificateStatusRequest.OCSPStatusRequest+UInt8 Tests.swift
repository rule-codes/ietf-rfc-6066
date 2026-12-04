#if Byte
    import IETF_RFC_6066
    import IETF_RFC_6066_Standard_Library_Integration
    import Testing

    enum `IETF.RFC.6066.CertificateStatusRequest.OCSPStatusRequest Tests` {}

    extension `IETF.RFC.6066.CertificateStatusRequest.OCSPStatusRequest Tests` {
        @Suite struct Integration {
            @Test
            func `forwarder constructs from UInt8 bytes`() throws {
                let responderIDs: [[UInt8]] = [[0xAA, 0xBB]]
                let requestExtensions: [UInt8] = [0xCC]
                let request = try IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest(
                    responderIDList: responderIDs,
                    requestExtensions: requestExtensions
                )
                #expect(request.responderIDList.count == 1)
                #expect(request.responderIDList[0].count == 2)
                #expect(request.requestExtensions.count == 1)
            }
        }
    }
#endif
