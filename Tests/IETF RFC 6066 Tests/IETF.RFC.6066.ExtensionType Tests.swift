import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ExtensionType Tests` {}

extension `IETF.RFC.6066.ExtensionType Tests` {
    @Suite struct Unit {
        @Test
        func `RFC 6066 code points`() {
            #expect(IETF.RFC.`9846`.ExtensionType.serverName.rawValue == 0)
            #expect(IETF.RFC.`6066`.ExtensionType.maxFragmentLength.rawValue == 1)
            #expect(IETF.RFC.`6066`.ExtensionType.clientCertificateURL.rawValue == 2)
            #expect(IETF.RFC.`6066`.ExtensionType.trustedCAKeys.rawValue == 3)
            #expect(IETF.RFC.`6066`.ExtensionType.truncatedHMAC.rawValue == 4)
            #expect(IETF.RFC.`9846`.ExtensionType.statusRequest.rawValue == 5)
        }

        @Test
        func `RFC 6066 §9 alerts`() {
            #expect(IETF.RFC.`9846`.Alert.Description.unrecognizedName.rawValue == 112)
            #expect(IETF.RFC.`9846`.Alert.Description.badCertificateStatusResponse.rawValue == 113)
            #expect(IETF.RFC.`6066`.Alert.badCertificateHashValue.rawValue == 114)
        }
    }
}
