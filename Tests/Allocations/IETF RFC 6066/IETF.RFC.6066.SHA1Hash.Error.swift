#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_6066
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.6066.SHA1Hash.Error.description interpolates the length into its message`() {
            Self.record("IETF.RFC.`6066`.SHA1Hash.Error.description", expected: 2) {
                Benchmark.consume(IETF.RFC.`6066`.SHA1Hash.Error.invalidLength(19).description)
            }
        }
    }
#endif
