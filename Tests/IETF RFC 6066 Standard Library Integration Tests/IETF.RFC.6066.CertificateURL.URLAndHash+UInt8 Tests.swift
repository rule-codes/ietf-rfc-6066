#if Byte
    import IETF_RFC_6066
    import IETF_RFC_6066_Standard_Library_Integration
    import Testing

    enum `IETF.RFC.6066.CertificateURL.URLAndHash Tests` {}

    extension `IETF.RFC.6066.CertificateURL.URLAndHash Tests` {
        @Suite struct Integration {
            @Test
            func `forwarder constructs from UInt8 bytes`() throws {
                let url: [UInt8] = Array("http://example.com/cert.der".utf8)
                let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: Array(repeating: 0xCD, count: 20) as [UInt8])
                let entry = try IETF.RFC.`6066`.CertificateURL.URLAndHash(url: url, sha1Hash: hash)
                #expect(entry.url.count == url.count)
                #expect(entry.sha1Hash == hash)
            }

            @Test
            func `forwarder rejects an empty url`() throws {
                let url: [UInt8] = []
                let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: Array(repeating: 0xCD, count: 20) as [UInt8])
                #expect(throws: IETF.RFC.`6066`.CertificateURL.URLAndHash.Error.emptyURL) {
                    try IETF.RFC.`6066`.CertificateURL.URLAndHash(url: url, sha1Hash: hash)
                }
            }
        }
    }
#endif
