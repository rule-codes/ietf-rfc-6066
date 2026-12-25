public import IETF_RFC_9846

extension IETF.RFC.`6066` {

    @frozen public enum Alert {}
}

extension IETF.RFC.`6066`.Alert {
    public static let badCertificateHashValue = IETF.RFC.`9846`.Alert.Description(rawValue: 114)
}
