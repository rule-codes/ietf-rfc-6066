import Binary
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_6066

enum `IETF.RFC.6066.CertificateURL Tests` {}

extension `IETF.RFC.6066.CertificateURL Tests` {
    static let url: [Byte] = [Byte(0x68), Byte(0x74), Byte(0x74), Byte(0x70), Byte(0x3A), Byte(0x2F), Byte(0x2F), Byte(0x78)]

    static let hash: [Byte] = Array(repeating: Byte(0xCD), count: 20)
}

extension `IETF.RFC.6066.CertificateURL Tests` {
    @Suite struct Unit {
        @Test
        func `Serializes cert chain type and the url_and_hash_list`() throws {
            let entry = try IETF.RFC.`6066`.CertificateURL.URLAndHash(
                url: `IETF.RFC.6066.CertificateURL Tests`.url,
                sha1Hash: try IETF.RFC.`6066`.SHA1Hash(rawValue: `IETF.RFC.6066.CertificateURL Tests`.hash)
            )
            let message = try IETF.RFC.`6066`.CertificateURL(
                type: .individualCerts,
                urlAndHashList: [entry]
            )

            let expected: [Byte] =
                [Byte(0x00), Byte(0x00), Byte(0x1F), Byte(0x00), Byte(0x08)] + `IETF.RFC.6066.CertificateURL Tests`.url + [Byte(0x01)] + `IETF.RFC.6066.CertificateURL Tests`.hash
            #expect(message.bytes == expected)
        }

        @Test
        func `Round-trips`() throws {
            let entry = try IETF.RFC.`6066`.CertificateURL.URLAndHash(
                url: `IETF.RFC.6066.CertificateURL Tests`.url,
                sha1Hash: try IETF.RFC.`6066`.SHA1Hash(rawValue: `IETF.RFC.6066.CertificateURL Tests`.hash)
            )
            let message = try IETF.RFC.`6066`.CertificateURL(type: .pkipath, urlAndHashList: [entry, entry])
            #expect(try IETF.RFC.`6066`.CertificateURL(binary: message.bytes) == message)
        }
    }

    @Suite struct `Edge Case` {
        @Test
        func `Rejects an empty url_and_hash_list`() {
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.emptyList) {
                try IETF.RFC.`6066`.CertificateURL(type: .individualCerts, urlAndHashList: [])
            }
        }

        @Test
        func `Rejects a padding byte other than 0x01`() {
            let bytes: [Byte] =
                [Byte(0x00), Byte(0x00), Byte(0x1F), Byte(0x00), Byte(0x08)] + `IETF.RFC.6066.CertificateURL Tests`.url + [Byte(0x00)] + `IETF.RFC.6066.CertificateURL Tests`.hash
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.invalidPadding(0)) {
                try IETF.RFC.`6066`.CertificateURL(binary: bytes)
            }
        }

        @Test
        func `url_and_hash_list encoding is bounded at 65535 bytes`() throws {
            let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: `IETF.RFC.6066.CertificateURL Tests`.hash)
            let largest = try IETF.RFC.`6066`.CertificateURL.URLAndHash(
                url: Array(repeating: Byte(0x61), count: 65512),
                sha1Hash: hash
            )
            let message = try IETF.RFC.`6066`.CertificateURL(type: .individualCerts, urlAndHashList: [largest])
            #expect(message.bytes.count == 1 + 2 + 65535)
            #expect(try IETF.RFC.`6066`.CertificateURL(binary: message.bytes) == message)

            let tooLarge = try IETF.RFC.`6066`.CertificateURL.URLAndHash(
                url: Array(repeating: Byte(0x61), count: 65513),
                sha1Hash: hash
            )
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.listTooLong(65536)) {
                try IETF.RFC.`6066`.CertificateURL(type: .individualCerts, urlAndHashList: [tooLarge])
            }
        }

        @Test
        func `URL is bounded at 65535 bytes`() throws {
            let hash = try IETF.RFC.`6066`.SHA1Hash(rawValue: `IETF.RFC.6066.CertificateURL Tests`.hash)
            let largest = try IETF.RFC.`6066`.CertificateURL.URLAndHash(url: Array(repeating: Byte(0x61), count: 65535), sha1Hash: hash)
            #expect(largest.bytes.prefix(2) == [Byte(0xFF), Byte(0xFF)])
            #expect(largest.bytes.count == 2 + 65535 + 1 + 20)

            #expect(throws: IETF.RFC.`6066`.CertificateURL.URLAndHash.Error.urlTooLong(65536)) {
                try IETF.RFC.`6066`.CertificateURL.URLAndHash(url: Array(repeating: Byte(0x61), count: 65536), sha1Hash: hash)
            }
        }

        @Test
        func `Rejects a truncated message`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x1F), Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.truncated) {
                try IETF.RFC.`6066`.CertificateURL(binary: bytes)
            }
        }

        @Test
        func `Rejects an entry cut off by the end of the list`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x03), Byte(0x00), Byte(0x01), Byte(0x61)]
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.truncated) {
                try IETF.RFC.`6066`.CertificateURL(binary: bytes)
            }
        }

        @Test
        func `Rejects an empty URL when decoding`() {
            let bytes: [Byte] = [Byte(0x00), Byte(0x00), Byte(0x17), Byte(0x00), Byte(0x00), Byte(0x01)] + `IETF.RFC.6066.CertificateURL Tests`.hash
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.invalidURLAndHash(.emptyURL)) {
                try IETF.RFC.`6066`.CertificateURL(binary: bytes)
            }
        }

        @Test
        func `Rejects trailing bytes`() throws {
            let entry = try IETF.RFC.`6066`.CertificateURL.URLAndHash(
                url: `IETF.RFC.6066.CertificateURL Tests`.url,
                sha1Hash: try IETF.RFC.`6066`.SHA1Hash(rawValue: `IETF.RFC.6066.CertificateURL Tests`.hash)
            )
            let bytes = try IETF.RFC.`6066`.CertificateURL(type: .pkipath, urlAndHashList: [entry]).bytes + [Byte(0x00)]
            #expect(throws: IETF.RFC.`6066`.CertificateURL.Error.trailingData(1)) {
                try IETF.RFC.`6066`.CertificateURL(binary: bytes)
            }
        }
    }
}
