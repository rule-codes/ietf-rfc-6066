import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.Error Tests` {}

extension `IETF.RFC.6066.Error Tests` {
    @Suite struct Unit {
        @Test
        func `CertificateStatus.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.CertificateStatus.Error.emptyResponse.description == "TLS CertificateStatus OCSP response cannot be empty")
            #expect(IETF.RFC.`6066`.CertificateStatus.Error.responseTooLong(65536).description == "TLS CertificateStatus OCSP response too long: 65536 bytes (max 16777215)")
            #expect(IETF.RFC.`6066`.CertificateStatus.Error.unsupportedStatusType(9).description == "TLS CertificateStatus has unsupported status_type 9 (only ocsp(1) is defined)")
            #expect(IETF.RFC.`6066`.CertificateStatus.Error.truncated.description == "TLS CertificateStatus truncated")
            #expect(IETF.RFC.`6066`.CertificateStatus.Error.trailingData(3).description == "TLS CertificateStatus has 3 trailing bytes")
        }

        @Test
        func `CertificateStatusRequest.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.CertificateStatusRequest.Error.unsupportedStatusType(9).description == "TLS status_request has unsupported status_type 9 (only ocsp(1) is defined)")
            #expect(
                IETF.RFC.`6066`.CertificateStatusRequest.Error.invalidRequest(.emptyResponderID).description
                    == "TLS status_request has an invalid OCSP request: TLS OCSPStatusRequest ResponderID cannot be empty"
            )
            #expect(IETF.RFC.`6066`.CertificateStatusRequest.Error.truncated.description == "TLS status_request truncated")
            #expect(IETF.RFC.`6066`.CertificateStatusRequest.Error.trailingData(3).description == "TLS status_request has 3 trailing bytes")
        }

        @Test
        func `CertificateStatusRequest.OCSPStatusRequest.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.emptyResponderID.description == "TLS OCSPStatusRequest ResponderID cannot be empty")
            #expect(IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.responderIDTooLong(65536).description == "TLS OCSPStatusRequest ResponderID too long: 65536 bytes (max 65535)")
            #expect(
                IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.responderIDListTooLong(65536).description
                    == "TLS OCSPStatusRequest responder_id_list too long: 65536 bytes (max 65535)"
            )
            #expect(
                IETF.RFC.`6066`.CertificateStatusRequest.OCSPStatusRequest.Error.requestExtensionsTooLong(65536).description
                    == "TLS OCSPStatusRequest request_extensions too long: 65536 bytes (max 65535)"
            )
        }

        @Test
        func `CertificateURL.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.CertificateURL.Error.emptyList.description == "TLS CertificateURL requires at least one url_and_hash entry")
            #expect(IETF.RFC.`6066`.CertificateURL.Error.listTooLong(65536).description == "TLS CertificateURL url_and_hash_list too long: 65536 bytes (max 65535)")
            #expect(IETF.RFC.`6066`.CertificateURL.Error.invalidPadding(9).description == "TLS CertificateURL padding byte must be 0x01, found 9")
            #expect(IETF.RFC.`6066`.CertificateURL.Error.invalidURLAndHash(.emptyURL).description == "TLS CertificateURL has an invalid entry: TLS CertificateURL url cannot be empty")
            #expect(IETF.RFC.`6066`.CertificateURL.Error.truncated.description == "TLS CertificateURL truncated")
            #expect(IETF.RFC.`6066`.CertificateURL.Error.trailingData(3).description == "TLS CertificateURL has 3 trailing bytes")
        }

        @Test
        func `CertificateURL.URLAndHash.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.CertificateURL.URLAndHash.Error.emptyURL.description == "TLS CertificateURL url cannot be empty")
            #expect(IETF.RFC.`6066`.CertificateURL.URLAndHash.Error.urlTooLong(65536).description == "TLS CertificateURL url too long: 65536 bytes (max 65535)")
        }

        @Test
        func `ClientCertificateURL.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.ClientCertificateURL.Error.trailingData(3).description == "TLS client_certificate_url body must be empty, found 3 bytes")
        }

        @Test
        func `Fragment.Length.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.Fragment.Length.Error.unknownLength(9).description == "TLS max_fragment_length has illegal value 9 (allowed: 1...4)")
            #expect(IETF.RFC.`6066`.Fragment.Length.Error.truncated.description == "TLS max_fragment_length truncated")
            #expect(IETF.RFC.`6066`.Fragment.Length.Error.trailingData(3).description == "TLS max_fragment_length has 3 trailing bytes")
        }

        @Test
        func `HMAC.Truncated.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.HMAC.Truncated.Error.trailingData(3).description == "TLS truncated_hmac body must be empty, found 3 bytes")
        }

        @Test
        func `Host.Name.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.Host.Name.Error.empty.description == "TLS server_name host_name cannot be empty")
            #expect(IETF.RFC.`6066`.Host.Name.Error.tooLong(65536).description == "TLS server_name host_name too long: 65536 bytes (max 65535)")
            #expect(IETF.RFC.`6066`.Host.Name.Error.nonASCII.description == "TLS server_name host_name must be ASCII (A-label encode internationalized names)")
            #expect(IETF.RFC.`6066`.Host.Name.Error.trailingDot.description == "TLS server_name host_name must not have a trailing dot")
            #expect(IETF.RFC.`6066`.Host.Name.Error.truncated.description == "TLS server_name host_name truncated")
            #expect(IETF.RFC.`6066`.Host.Name.Error.trailingData(3).description == "TLS server_name host_name has 3 trailing bytes")
        }

        @Test
        func `SHA1Hash.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.SHA1Hash.Error.invalidLength(65536).description == "TLS SHA1Hash must be exactly 20 bytes, found 65536")
        }

        @Test
        func `ServerName.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.ServerName.Error.unknownNameType(9).description == "TLS server_name has unknown name_type 9 (only host_name(0) is defined)")
            #expect(IETF.RFC.`6066`.ServerName.Error.invalidHostName(.empty).description == "TLS server_name has invalid host_name: TLS server_name host_name cannot be empty")
            #expect(IETF.RFC.`6066`.ServerName.Error.truncated.description == "TLS server_name entry truncated")
            #expect(IETF.RFC.`6066`.ServerName.Error.trailingData(3).description == "TLS server_name entry has 3 trailing bytes")
        }

        @Test
        func `ServerNameList.Acknowledgement.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.ServerNameList.Acknowledgement.Error.trailingData(3).description == "TLS server_name server response must be empty, found 3 bytes")
        }

        @Test
        func `ServerNameList.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.ServerNameList.Error.empty.description == "TLS server_name list requires at least one name")
            #expect(IETF.RFC.`6066`.ServerNameList.Error.duplicateNameType(.hostName).description == "TLS server_name list has more than one name of type host_name")
            #expect(IETF.RFC.`6066`.ServerNameList.Error.listTooLong(65536).description == "TLS server_name list too long: 65536 bytes (max 65535)")
            #expect(IETF.RFC.`6066`.ServerNameList.Error.unknownNameType(9).description == "TLS server_name list has unknown name_type 9 (only host_name(0) is defined)")
            #expect(IETF.RFC.`6066`.ServerNameList.Error.invalidHostName(.empty).description == "TLS server_name list has invalid host_name: TLS server_name host_name cannot be empty")
            #expect(IETF.RFC.`6066`.ServerNameList.Error.truncated.description == "TLS server_name list truncated")
            #expect(IETF.RFC.`6066`.ServerNameList.Error.trailingData(3).description == "TLS server_name list has 3 trailing bytes")
        }

        @Test
        func `TrustedAuthorities.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.TrustedAuthorities.Error.unknownIdentifierType(9).description == "TLS trusted_ca_keys has unknown identifier_type 9")
            #expect(
                IETF.RFC.`6066`.TrustedAuthorities.Error.invalidDistinguishedName(.empty).description
                    == "TLS trusted_ca_keys has an invalid x509_name: TLS trusted_ca_keys DistinguishedName cannot be empty"
            )
            #expect(IETF.RFC.`6066`.TrustedAuthorities.Error.listTooLong(65536).description == "TLS trusted_ca_keys list too long: 65536 bytes (max 65535)")
            #expect(IETF.RFC.`6066`.TrustedAuthorities.Error.truncated.description == "TLS trusted_ca_keys truncated")
            #expect(IETF.RFC.`6066`.TrustedAuthorities.Error.trailingData(3).description == "TLS trusted_ca_keys has 3 trailing bytes")
        }

        @Test
        func `TrustedAuthority.DistinguishedName.Error says what is wrong`() {
            #expect(IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error.empty.description == "TLS trusted_ca_keys DistinguishedName cannot be empty")
            #expect(IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error.tooLong(65536).description == "TLS trusted_ca_keys DistinguishedName too long: 65536 bytes (max 65535)")
        }
    }
}
