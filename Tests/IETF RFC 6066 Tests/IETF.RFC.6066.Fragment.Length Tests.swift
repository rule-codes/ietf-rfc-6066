import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.Fragment.Length Tests` {}

extension `IETF.RFC.6066.Fragment.Length Tests` {
    @Suite struct Unit {
        @Test
        func `Code points map to fragment lengths`() {
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes512.rawValue == 1)
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes1024.rawValue == 2)
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes2048.rawValue == 3)
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes4096.rawValue == 4)

            #expect(IETF.RFC.`6066`.Fragment.Length.bytes512.fragmentLength == 512)
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes1024.fragmentLength == 1024)
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes2048.fragmentLength == 2048)
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes4096.fragmentLength == 4096)
        }

        @Test
        func `Serializes to a single byte`() {
            let expected: [Byte] = [Byte(0x02)]
            #expect(IETF.RFC.`6066`.Fragment.Length.bytes1024.bytes == expected)
        }

        @Test(arguments: IETF.RFC.`6066`.Fragment.Length.allCases)
        func `Round-trips`(value: IETF.RFC.`6066`.Fragment.Length) throws {
            #expect(try IETF.RFC.`6066`.Fragment.Length(binary: value.bytes) == value)
            #expect(try value.extensionData.type == IETF.RFC.`6066`.ExtensionType.maxFragmentLength)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects an illegal code point`() {
            let bytes: [Byte] = [Byte(0x05)]
            #expect(throws: IETF.RFC.`6066`.Fragment.Length.Error.unknownLength(5)) {
                try IETF.RFC.`6066`.Fragment.Length(binary: bytes)
            }
        }

        @Test
        func `Rejects trailing bytes`() {
            let bytes: [Byte] = [Byte(0x02), Byte(0x02)]
            #expect(throws: IETF.RFC.`6066`.Fragment.Length.Error.trailingData(1)) {
                try IETF.RFC.`6066`.Fragment.Length(binary: bytes)
            }
        }

        @Test
        func `Rejects an empty body`() {
            let empty: [Byte] = []
            #expect(throws: IETF.RFC.`6066`.Fragment.Length.Error.truncated) {
                try IETF.RFC.`6066`.Fragment.Length(binary: empty)
            }
        }
    }
}
