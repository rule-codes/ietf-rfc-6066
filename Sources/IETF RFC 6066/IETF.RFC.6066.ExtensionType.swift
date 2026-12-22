public import IETF_RFC_8446

extension IETF.RFC.`6066` {

    @frozen public enum ExtensionType {}
}

extension IETF.RFC.`6066`.ExtensionType {
    public static let clientCertificateURL = IETF.RFC.`8446`.ExtensionType(rawValue: 2)

    public static let trustedCAKeys = IETF.RFC.`8446`.ExtensionType(rawValue: 3)

    public static let truncatedHMAC = IETF.RFC.`8446`.ExtensionType(rawValue: 4)
}
