#if Byte
    import IETF_RFC_6066
    import IETF_RFC_6066_Standard_Library_Integration
    import Testing

    enum `IETF.RFC.6066.SHA1Hash Tests` {}

    extension `IETF.RFC.6066.SHA1Hash Tests` {
        @Suite struct Integration {
            @Test
            func `forwarder constructs from UInt8 bytes`() throws {
                let uint8Bytes: [UInt8] = Array(repeating: 0xAB, count: 20)
                let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: uint8Bytes)
                let bytes = hash.rawValue
                #expect(bytes.count == 20)
            }

            @Test
            func `forwarder rejects a wrong length`() {
                let uint8Bytes: [UInt8] = Array(repeating: 0xAB, count: 19)
                #expect(throws: IETF.RFC.`6066`.SHA1Hash.Error.invalidLength(19)) {
                    try IETF.RFC.`6066`.SHA1Hash(rawValue: uint8Bytes)
                }
            }
        }
    }
#endif
