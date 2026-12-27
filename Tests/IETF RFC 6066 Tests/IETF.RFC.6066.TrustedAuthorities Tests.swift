import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.TrustedAuthorities Tests` {}

extension `IETF.RFC.6066.TrustedAuthorities Tests` {
    @Suite struct Unit {
        @Test
        func `Empty list serializes to a zero-length vector`() throws {
            let value = IETF.RFC.`6066`.TrustedAuthorities()
            let expected: [Byte] = [Byte(0x00), Byte(0x00)]

            #expect(value.bytes == expected)
            #expect(try value.extensionData.type == IETF.RFC.`6066`.ExtensionType.trustedCAKeys)
        }

        @Test
        func `Serializes each identifier variant byte-for-byte`() throws {
            let distinguishedName = try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(
                rawValue: [Byte(0x30), Byte(0x00)]
            )
            let value = try IETF.RFC.`6066`.TrustedAuthorities(
                trustedAuthoritiesList: [.preAgreed, .x509Name(distinguishedName)]
            )

            let expected: [Byte] = [Byte(0x00), Byte(0x06), Byte(0x00), Byte(0x02), Byte(0x00), Byte(0x02), Byte(0x30), Byte(0x00)]
            #expect(value.bytes == expected)
        }

        @Test
        func `Round-trips every identifier type`() throws {
            let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: Array(repeating: Byte(0xAB), count: 20))
            let value = try IETF.RFC.`6066`.TrustedAuthorities(
                trustedAuthoritiesList: [
                    .preAgreed,
                    .keySHA1Hash(hash),
                    .x509Name(
                        IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(
                            rawValue: [Byte(0x30), Byte(0x03), Byte(0x02), Byte(0x01), Byte(0x00)]
                        )
                    ),
                    .certSHA1Hash(hash),
                ]
            )
            #expect(try IETF.RFC.`6066`.TrustedAuthorities(binary: value.bytes) == value)

            #expect(value.trustedAuthoritiesList[0].identifierType == .preAgreed)
            #expect(value.trustedAuthoritiesList[1].identifierType == .keySHA1Hash)
            #expect(value.trustedAuthoritiesList[2].identifierType == .x509Name)
            #expect(value.trustedAuthoritiesList[3].identifierType == .certSHA1Hash)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `DistinguishedName is bounded 1...65535 bytes`() throws {
            #expect(throws: IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error.empty) {
                try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(rawValue: [])
            }
            #expect(throws: IETF.RFC.`6066`.TrustedAuthority.DistinguishedName.Error.tooLong(65536)) {
                try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(rawValue: Array(repeating: Byte(0x30), count: 65536))
            }
            let largest = try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(
                rawValue: Array(repeating: Byte(0x30), count: 65535)
            )
            let authority = IETF.RFC.`6066`.TrustedAuthority.x509Name(largest)
            #expect(authority.bytes.count == 1 + 2 + 65535)
        }

        @Test
        func `Rejects an empty x509_name when decoding`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x03), Byte(0x02), Byte(0x00), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.invalidDistinguishedName(.empty)) {
                try IETF.RFC.`6066`.TrustedAuthorities(binary: bytes)
            }
        }

        @Test
        func `List encoding is bounded at 65535 bytes`() throws {
            let largest = try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(
                rawValue: Array(repeating: Byte(0x30), count: 65532)
            )
            let value = try IETF.RFC.`6066`.TrustedAuthorities(trustedAuthoritiesList: [.x509Name(largest)])
            #expect(value.bytes.count == 2 + 65535)
            #expect(try IETF.RFC.`6066`.TrustedAuthorities(binary: value.bytes) == value)

            let tooLarge = try IETF.RFC.`6066`.TrustedAuthority.DistinguishedName(
                rawValue: Array(repeating: Byte(0x30), count: 65533)
            )
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.listTooLong(65536)) {
                try IETF.RFC.`6066`.TrustedAuthorities(trustedAuthoritiesList: [.x509Name(tooLarge)])
            }
        }

        @Test
        func `Rejects an unknown identifier type`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x01), Byte(0x04)]
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.unknownIdentifierType(4)) {
                try IETF.RFC.`6066`.TrustedAuthorities(binary: bytes)
            }
        }

        @Test
        func `Rejects a truncated hash`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x03), Byte(0x01), Byte(0xAB), Byte(0xCD)]
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.truncated) {
                try IETF.RFC.`6066`.TrustedAuthorities(binary: bytes)
            }
        }

        @Test
        func `Rejects a truncated list`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x02), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.truncated) {
                try IETF.RFC.`6066`.TrustedAuthorities(binary: bytes)
            }
        }

        @Test(arguments: [
            IETF.RFC.`6066`.TrustedAuthority.IdentifierType.keySHA1Hash,
            IETF.RFC.`6066`.TrustedAuthority.IdentifierType.x509Name,
            IETF.RFC.`6066`.TrustedAuthority.IdentifierType.certSHA1Hash,
        ])
        func `Rejects an identifier cut off by the end of the list`(type: IETF.RFC.`6066`.TrustedAuthority.IdentifierType) {
            let bytes: [Byte] = [Byte(0x00), Byte(0x02), Byte(type.rawValue), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.truncated) {
                try IETF.RFC.`6066`.TrustedAuthorities(binary: bytes)
            }
        }

        @Test
        func `Rejects trailing bytes`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.TrustedAuthorities.Error.trailingData(1)) {
                try IETF.RFC.`6066`.TrustedAuthorities(binary: bytes)
            }
        }
    }
}
