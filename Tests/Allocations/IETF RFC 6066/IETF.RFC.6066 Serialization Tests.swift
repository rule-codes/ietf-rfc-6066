#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import IETF_RFC_6066
    import Testing

    extension Allocations {
        @Test
        func `Serializing into an empty buffer allocates the buffer alone`() {
            let request = IETF.RFC.`6066`.CertificateStatusRequest()
            let authorities = IETF.RFC.`6066`.TrustedAuthorities()
            Self.record("IETF.RFC.`6066`.CertificateStatusRequest.serialize(_:into:)", expected: 1) {
                var buffer: [Byte] = []
                IETF.RFC.`6066`.CertificateStatusRequest.serialize(request, into: &buffer)
                Benchmark.consume(buffer)
            }
            Self.record("IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.serialize(_:into:)", expected: 1) {
                var buffer: [Byte] = []
                IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.serialize(request.request, into: &buffer)
                Benchmark.consume(buffer)
            }
            Self.record("IETF.RFC.`6066`.TrustedAuthorities.serialize(_:into:)", expected: 1) {
                var buffer: [Byte] = []
                IETF.RFC.`6066`.TrustedAuthorities.serialize(authorities, into: &buffer)
                Benchmark.consume(buffer)
            }
        }

        @Test
        func `Extension data holds its bytes in one array`() {
            let request = IETF.RFC.`6066`.CertificateStatusRequest()
            let authorities = IETF.RFC.`6066`.TrustedAuthorities()
            Self.record("IETF.RFC.`6066`.CertificateStatusRequest.extensionData", expected: 1) {
                do { Benchmark.consume(try request.extensionData) } catch {}
            }
            Self.record("IETF.RFC.`6066`.TrustedAuthorities.extensionData", expected: 1) {
                do { Benchmark.consume(try authorities.extensionData) } catch {}
            }
            Self.record("IETF.RFC.`6066`.Fragment.Length.extensionData", expected: 1) {
                do { Benchmark.consume(try IETF.RFC.`6066`.Fragment.Length.bytes512.extensionData) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6066.Host.Name.init(_:) keeps its bytes in one array`() {
            let name = "example.com"
            Self.record("IETF.RFC.`6066`.Host.Name.init(_:)", expected: 1) {
                do { Benchmark.consume(try IETF.RFC.`6066`.Host.Name(name)) } catch {}
            }
        }

        @Test
        func `A server name list is one array, and so are its bytes`() {
            do throws(any Swift.Error) {
                let host = try IETF.RFC.`6066`.Host.Name("example.com")
                let name = IETF.RFC.`6066`.ServerName(hostName: host)
                let names = [name]
                let list = try IETF.RFC.`6066`.ServerNameList(hostName: host)
                Self.record("IETF.RFC.`6066`.ServerNameList.init(hostName:)", expected: 1) {
                    do { Benchmark.consume(try IETF.RFC.`6066`.ServerNameList(hostName: host)) } catch {}
                }
                Self.record("IETF.RFC.`6066`.ServerNameList.init(serverNameList:)", expected: 1) {
                    do { Benchmark.consume(try IETF.RFC.`6066`.ServerNameList(serverNameList: names)) } catch {}
                }
                Self.record("IETF.RFC.`6066`.ServerName.serialize(_:into:)", expected: 1) {
                    var buffer: [Byte] = []
                    IETF.RFC.`6066`.ServerName.serialize(name, into: &buffer)
                    Benchmark.consume(buffer)
                }
                Self.record("IETF.RFC.`6066`.ServerNameList.serialize(_:into:)", expected: 1) {
                    var buffer: [Byte] = []
                    IETF.RFC.`6066`.ServerNameList.serialize(list, into: &buffer)
                    Benchmark.consume(buffer)
                }
                Self.record("IETF.RFC.`6066`.ServerNameList.extensionData", expected: 1) {
                    do { Benchmark.consume(try list.extensionData) } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }

        @Test
        func `A certificate status serializes into one array`() {
            do throws(any Swift.Error) {
                let status = try IETF.RFC.`6066`.CertificateStatus(response: "response".utf8.map(Byte.init(bitPattern:)))
                Self.record("IETF.RFC.`6066`.CertificateStatus.serialize(_:into:)", expected: 1) {
                    var buffer: [Byte] = []
                    IETF.RFC.`6066`.CertificateStatus.serialize(status, into: &buffer)
                    Benchmark.consume(buffer)
                }
                Self.record("IETF.RFC.`6066`.CertificateStatus.extensionData", expected: 1) {
                    do { Benchmark.consume(try status.extensionData) } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }

        @Test
        func `A certificate URL message is counted from its hash up`() {
            do throws(any Swift.Error) {
                let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: Array(repeating: Byte(0xCD), count: 20))
                let url = "http://x".utf8.map(Byte.init(bitPattern:))
                let entry = try IETF.RFC.`6066`.CertificateURL.URLAndHash(url: url, sha1Hash: hash)
                let entries = [entry]
                let message = try IETF.RFC.`6066`.CertificateURL(type: .pkipath, urlAndHashList: entries)
                Self.record("IETF.RFC.`6066`.SHA1Hash.serialize(_:into:)", expected: 1) {
                    var buffer: [Byte] = []
                    IETF.RFC.`6066`.SHA1Hash.serialize(hash, into: &buffer)
                    Benchmark.consume(buffer)
                }
                Self.record("IETF.RFC.`6066`.CertificateURL.URLAndHash.init(url:sha1Hash:)", expected: 0) {
                    do { Benchmark.consume(try IETF.RFC.`6066`.CertificateURL.URLAndHash(url: url, sha1Hash: hash)) } catch {}
                }
                Self.record("IETF.RFC.`6066`.CertificateURL.URLAndHash.serialize(_:into:)", expected: 1) {
                    var buffer: [Byte] = []
                    buffer.reserveCapacity(64)
                    IETF.RFC.`6066`.CertificateURL.URLAndHash.serialize(entry, into: &buffer)
                    Benchmark.consume(buffer)
                }
                Self.record("IETF.RFC.`6066`.CertificateURL.init(type:urlAndHashList:)", expected: 0) {
                    do { Benchmark.consume(try IETF.RFC.`6066`.CertificateURL(type: .pkipath, urlAndHashList: entries)) } catch {}
                }
                Self.record("IETF.RFC.`6066`.CertificateURL.serialize(_:into:)", expected: 4) {
                    var buffer: [Byte] = []
                    buffer.reserveCapacity(64)
                    IETF.RFC.`6066`.CertificateURL.serialize(message, into: &buffer)
                    Benchmark.consume(buffer)
                }
            } catch {
                Issue.record(error)
            }
        }
    }
#endif
