#if Byte
    import IETF_RFC_6066
    import IETF_RFC_6066_Standard_Library_Integration
    import Testing

    enum `IETF.RFC.6066.Host.Name Tests` {}

    extension `IETF.RFC.6066.Host.Name Tests` {
        @Suite struct Integration {
            @Test
            func `forwarder constructs from UInt8 bytes`() throws {
                let uint8Bytes: [UInt8] = Array("example.com".utf8)
                let hostName = try IETF.RFC.`6066`.Host.Name(rawValue: uint8Bytes)
                #expect(hostName.description == "example.com")
            }

            @Test
            func `forwarder rejects empty UInt8 bytes`() {
                let uint8Bytes: [UInt8] = []
                #expect(throws: IETF.RFC.`6066`.Host.Name.Error.empty) {
                    try IETF.RFC.`6066`.Host.Name(rawValue: uint8Bytes)
                }
            }

            @Test
            func `forwarder rejects a trailing dot`() {
                let uint8Bytes: [UInt8] = Array("example.com.".utf8)
                #expect(throws: IETF.RFC.`6066`.Host.Name.Error.trailingDot) {
                    try IETF.RFC.`6066`.Host.Name(rawValue: uint8Bytes)
                }
            }
        }
    }
#endif
