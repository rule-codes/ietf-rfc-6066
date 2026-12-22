public import IETF_RFC_8446

extension IETF.RFC.`6066` {

    @frozen public enum Alert {}
}

extension IETF.RFC.`6066`.Alert {
    public static let badCertificateHashValue = IETF.RFC.`8446`.Alert.Description(rawValue: 114)
}
