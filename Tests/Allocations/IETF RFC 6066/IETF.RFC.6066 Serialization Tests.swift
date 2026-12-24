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
    }
#endif
