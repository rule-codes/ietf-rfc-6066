import Binary
import IETF_RFC_8446
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.SHA1Hash Tests` {}

extension `IETF.RFC.6066.SHA1Hash Tests` {
    @Suite struct `Edge Case` {
        @Test
        func `SHA1Hash requires exactly 20 bytes`() {
            let short: [Byte] = [Byte(0x01), Byte(0x02), Byte(0x03)]
            #expect(throws: IETF.RFC.`6066`.SHA1Hash.Error.invalidLength(3)) {
                try IETF.RFC.`6066`.SHA1Hash(rawValue: short)
            }
        }
    }
}
