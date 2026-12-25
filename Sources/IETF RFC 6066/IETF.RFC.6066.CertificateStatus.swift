public import Binary
public import IETF_RFC_9846

extension IETF.RFC.`6066` {
    @frozen public struct CertificateStatus: Hashable {
        public let response: [Byte]

        init(__unchecked: Void, response: [Byte]) {
            self.response = response
        }

        public init(response: [Byte]) throws(Error) {
            guard !response.isEmpty else {
                throw Error.emptyResponse
            }
            guard response.count <= 0xFF_FFFF else {
                throw Error.responseTooLong(response.count)
            }
            self.init(__unchecked: (), response: response)
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatus {
    public var statusType: IETF.RFC.`6066`.CertificateStatusType { .ocsp }

    public static let extensionType: IETF.RFC.`9846`.ExtensionType = .statusRequest

    public var extensionData: IETF.RFC.`9846`.Extension.Data {
        get throws(IETF.RFC.`9846`.Extension.Data.Error) {
            try IETF.RFC.`9846`.Extension.Data(type: Self.extensionType, data: self.bytes)
        }
    }
}

extension IETF.RFC.`6066`.CertificateStatus: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        if buffer.isEmpty { buffer.reserveCapacity(4 + value.response.count) }
        buffer.append(value.statusType.byte)
        IETF.RFC.`6066`.Wire.appendVector24(value.response, into: &buffer)
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))

        let statusType: UInt8
        do throws(IETF.RFC.`6066`.Wire.Error) {
            statusType = try reader.byte()
        } catch {
            throw .truncated
        }
        guard statusType == IETF.RFC.`6066`.CertificateStatusType.ocsp.rawValue else {
            throw .unsupportedStatusType(statusType)
        }

        let response: [Byte]
        do throws(IETF.RFC.`6066`.Wire.Error) {
            response = try reader.vector24()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }
        try self.init(response: response)
    }
}
