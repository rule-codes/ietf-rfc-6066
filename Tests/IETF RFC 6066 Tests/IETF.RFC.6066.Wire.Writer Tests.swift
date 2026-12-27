import Binary
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.Wire.Writer Tests` {}

extension `IETF.RFC.6066.Wire.Writer Tests` {
    @Suite struct `Edge Case` {
        @Test
        func `The length of a list past the largest Int is the largest Int`() {
            #expect(IETF.RFC.`6066`.Wire.length(of: [Int.max - 1, 1]) { $0 } == Int.max)
            #expect(IETF.RFC.`6066`.Wire.length(of: [Int.max, 1]) { $0 } == Int.max)
        }

        @Test
        func `A sum past the largest Int is the largest Int`() {
            #expect(IETF.RFC.`6066`.Wire.sum(Int.max - 1, 1) == Int.max)
            #expect(IETF.RFC.`6066`.Wire.sum(Int.max, 1) == Int.max)
        }

        @Test(arguments: [0, 1, 255, 256, 65534, 65535])
        func `A length is two bytes, the high one first`(length: Int) {
            var buffer: [Byte] = []
            IETF.RFC.`6066`.Wire.appendLength16(length, into: &buffer)
            #expect(buffer == [Byte(UInt8(length / 256)), Byte(UInt8(length % 256))])
        }
    }
}
