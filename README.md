# ietf-rfc-6066

An independent implementation of IETF RFC 6066. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you build or read the TLS extensions of RFC 6066, most often Server Name Indication, and need their exact bytes inside a TLS handshake.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-6066", branch: "main")`
- `.product(name: "IETF RFC 6066", package: "ietf-rfc-6066")`
- `.product(name: "IETF RFC 6066 Standard Library Integration", package: "ietf-rfc-6066")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 6066` (library)
- `IETF RFC 6066 Standard Library Integration` (library)

## Traits

- `Byte`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_6066

- `IETF.RFC.6066` (enum)
- `IETF.RFC.6066.Alert` (enum)
- `IETF.RFC.6066.CertificateStatus` (struct)
- `IETF.RFC.6066.CertificateStatus.Error` (enum)
- `IETF.RFC.6066.CertificateStatusRequest` (struct)
- `IETF.RFC.6066.CertificateStatusRequest.Error` (enum)
- `IETF.RFC.6066.CertificateStatusRequest.OCSPStatusRequest` (struct)
- `IETF.RFC.6066.CertificateStatusRequest.OCSPStatusRequest.Error` (enum)
- `IETF.RFC.6066.CertificateStatusType` (struct)
- `IETF.RFC.6066.CertificateURL` (struct)
- `IETF.RFC.6066.CertificateURL.CertChainType` (struct)
- `IETF.RFC.6066.CertificateURL.Error` (enum)
- `IETF.RFC.6066.CertificateURL.URLAndHash` (struct)
- `IETF.RFC.6066.CertificateURL.URLAndHash.Error` (enum)
- `IETF.RFC.6066.ClientCertificateURL` (struct)
- `IETF.RFC.6066.ClientCertificateURL.Error` (enum)
- `IETF.RFC.6066.ExtensionType` (enum)
- `IETF.RFC.6066.Fragment` (enum)
- `IETF.RFC.6066.Fragment.Length` (enum)
- `IETF.RFC.6066.Fragment.Length.Error` (enum)
- `IETF.RFC.6066.HMAC` (enum)
- `IETF.RFC.6066.HMAC.Truncated` (struct)
- `IETF.RFC.6066.HMAC.Truncated.Error` (enum)
- `IETF.RFC.6066.Host` (enum)
- `IETF.RFC.6066.Host.Name` (struct)
- `IETF.RFC.6066.Host.Name.Error` (enum)
- `IETF.RFC.6066.SHA1Hash` (struct)
- `IETF.RFC.6066.SHA1Hash.Error` (enum)
- `IETF.RFC.6066.ServerName` (struct)
- `IETF.RFC.6066.ServerName.Error` (enum)
- `IETF.RFC.6066.ServerName.NameType` (struct)
- `IETF.RFC.6066.ServerNameList` (struct)
- `IETF.RFC.6066.ServerNameList.Acknowledgement` (struct)
- `IETF.RFC.6066.ServerNameList.Acknowledgement.Error` (enum)
- `IETF.RFC.6066.ServerNameList.Error` (enum)
- `IETF.RFC.6066.ServerNameList.UnknownNameTypes` (enum)
- `IETF.RFC.6066.TrustedAuthorities` (struct)
- `IETF.RFC.6066.TrustedAuthorities.Error` (enum)
- `IETF.RFC.6066.TrustedAuthority` (enum)
- `IETF.RFC.6066.TrustedAuthority.DistinguishedName` (struct)
- `IETF.RFC.6066.TrustedAuthority.DistinguishedName.Error` (enum)
- `IETF.RFC.6066.TrustedAuthority.IdentifierType` (struct)
