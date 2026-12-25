public import IETF_RFC_9846

extension IETF.RFC.`6066` {

    @frozen public enum ExtensionType {}
}

extension IETF.RFC.`6066`.ExtensionType {
    public static let maxFragmentLength = IETF.RFC.`9846`.ExtensionType(rawValue: 1)

    public static let clientCertificateURL = IETF.RFC.`9846`.ExtensionType(rawValue: 2)

    public static let trustedCAKeys = IETF.RFC.`9846`.ExtensionType(rawValue: 3)

    public static let truncatedHMAC = IETF.RFC.`9846`.ExtensionType(rawValue: 4)
}
