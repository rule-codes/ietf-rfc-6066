import Byte
import IETF_RFC_6066
import Testing

enum `IETF.RFC.6066 Registered Values Tests` {}

extension `IETF.RFC.6066 Registered Values Tests` {
    @Suite struct Unit {
        @Test
        func `a certificate status type prints its registered name, and others their number`() {
            #expect(IETF.RFC.`6066`.CertificateStatusType(rawValue: 1) == .ocsp)
            #expect(IETF.RFC.`6066`.CertificateStatusType.ocsp.description == "ocsp")
            #expect(IETF.RFC.`6066`.CertificateStatusType(rawValue: 9).description == "certificate_status_type(9)")
        }

        @Test
        func `a certificate chain type prints its registered name, and others their number`() {
            #expect(IETF.RFC.`6066`.CertificateURL.CertChainType.individualCerts.description == "individual_certs")
            #expect(IETF.RFC.`6066`.CertificateURL.CertChainType.pkipath.description == "pkipath")
            #expect(IETF.RFC.`6066`.CertificateURL.CertChainType(rawValue: 9).description == "cert_chain_type(9)")
        }

        @Test
        func `a name type made from its number is the registered one, and others print their number`() {
            #expect(IETF.RFC.`6066`.ServerName.NameType(rawValue: 0) == .hostName)
            #expect(IETF.RFC.`6066`.ServerName.NameType(rawValue: 9).description == "name_type(9)")
        }

        @Test
        func `a trusted authority identifier type prints its registered name, and others their number`() {
            #expect(IETF.RFC.`6066`.TrustedAuthority.IdentifierType(rawValue: 0).description == "pre_agreed")
            #expect(IETF.RFC.`6066`.TrustedAuthority.IdentifierType.keySHA1Hash.description == "key_sha1_hash")
            #expect(IETF.RFC.`6066`.TrustedAuthority.IdentifierType.x509Name.description == "x509_name")
            #expect(IETF.RFC.`6066`.TrustedAuthority.IdentifierType.certSHA1Hash.description == "cert_sha1_hash")
            #expect(IETF.RFC.`6066`.TrustedAuthority.IdentifierType(rawValue: 9).description == "identifier_type(9)")
        }

        @Test
        func `a SHA-1 hash read from bytes holds exactly twenty`() throws {
            let bytes = [Byte](repeating: Byte(7), count: 20)
            #expect(try IETF.RFC.`6066`.SHA1Hash(binary: bytes).rawValue == bytes)
            #expect(throws: IETF.RFC.`6066`.SHA1Hash.Error.invalidLength(19)) {
                try IETF.RFC.`6066`.SHA1Hash(binary: bytes.dropLast())
            }
        }
    }
}
