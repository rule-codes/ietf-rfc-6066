import Binary
import IETF_RFC_8446
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.ExtensionType Tests` {}

extension `IETF.RFC.6066.ExtensionType Tests` {
    @Suite struct Unit {
        @Test
        func `RFC 6066 code points`() {
            // The three RFC 6066 code points TLS 1.3 does not carry are declared
            // by this package; server_name(0), max_fragment_length(1) and
            // status_request(5) already live in RFC 8446's registry.
            #expect(IETF.RFC.`8446`.ExtensionType.serverName.rawValue == 0)
            #expect(IETF.RFC.`8446`.ExtensionType.maxFragmentLength.rawValue == 1)
            #expect(IETF.RFC.`8446`.ExtensionType.clientCertificateURL.rawValue == 2)
            #expect(IETF.RFC.`8446`.ExtensionType.trustedCAKeys.rawValue == 3)
            #expect(IETF.RFC.`8446`.ExtensionType.truncatedHMAC.rawValue == 4)
            #expect(IETF.RFC.`8446`.ExtensionType.statusRequest.rawValue == 5)
        }

        @Test
        func `RFC 6066 §9 alerts`() {
            // 112 and 113 are TLS 1.3 alerts and live in RFC 8446's registry;
            // 114 is RFC 6066-only and is added by this package.
            #expect(IETF.RFC.`8446`.Alert.Description.unrecognizedName.rawValue == 112)
            #expect(IETF.RFC.`8446`.Alert.Description.badCertificateStatusResponse.rawValue == 113)
            #expect(IETF.RFC.`8446`.Alert.Description.badCertificateHashValue.rawValue == 114)
        }
    }
}
