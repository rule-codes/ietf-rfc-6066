import Binary
import IETF_RFC_8446
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ExtensionType Tests` {}

extension `IETF.RFC.6066.ExtensionType Tests` {
    @Suite struct Unit {
        @Test
        func `RFC 6066 code points`() {
            #expect(IETF.RFC.`8446`.ExtensionType.serverName.rawValue == 0)
            #expect(IETF.RFC.`8446`.ExtensionType.maxFragmentLength.rawValue == 1)
            #expect(IETF.RFC.`8446`.ExtensionType.clientCertificateURL.rawValue == 2)
            #expect(IETF.RFC.`8446`.ExtensionType.trustedCAKeys.rawValue == 3)
            #expect(IETF.RFC.`8446`.ExtensionType.truncatedHMAC.rawValue == 4)
            #expect(IETF.RFC.`8446`.ExtensionType.statusRequest.rawValue == 5)
        }

        @Test
        func `RFC 6066 §9 alerts`() {
            #expect(IETF.RFC.`8446`.Alert.Description.unrecognizedName.rawValue == 112)
            #expect(IETF.RFC.`8446`.Alert.Description.badCertificateStatusResponse.rawValue == 113)
            #expect(IETF.RFC.`8446`.Alert.Description.badCertificateHashValue.rawValue == 114)
        }
    }
}
