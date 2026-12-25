public import Binary
public import IETF_RFC_9846

extension IETF.RFC.`6066`.Fragment {
    @frozen public enum Length: UInt8, Hashable, CaseIterable {
        case bytes512 = 1

        case bytes1024 = 2

        case bytes2048 = 3

        case bytes4096 = 4
    }
}

extension IETF.RFC.`6066`.Fragment.Length {
    public var fragmentLength: Int {
        switch self {
        case .bytes512: return 512
        case .bytes1024: return 1024
        case .bytes2048: return 2048
        case .bytes4096: return 4096
        }
    }

    public static let extensionType: IETF.RFC.`9846`.ExtensionType = IETF.RFC.`6066`.ExtensionType.maxFragmentLength

    public var extensionData: IETF.RFC.`9846`.Extension.Data {
        get throws(IETF.RFC.`9846`.Extension.Data.Error) {
            try IETF.RFC.`9846`.Extension.Data(type: Self.extensionType, data: self.bytes)
        }
    }
}

extension IETF.RFC.`6066`.Fragment.Length: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(Byte(value.rawValue))
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var reader = IETF.RFC.`6066`.Wire.Reader(Array(bytes))
        let rawValue: UInt8
        do throws(IETF.RFC.`6066`.Wire.Error) {
            rawValue = try reader.byte()
            try reader.expectEnd()
        } catch {
            switch error {
            case .trailingData(let remaining): throw .trailingData(remaining)
            case .truncated, .lengthOverflow: throw .truncated
            }
        }
        guard let value = Self(rawValue: rawValue) else {
            throw Error.unknownLength(rawValue)
        }
        self = value
    }
}

extension IETF.RFC.`6066`.Fragment.Length: CustomStringConvertible {
    public var description: String {
        switch self {
        case .bytes512: return "2^9"
        case .bytes1024: return "2^10"
        case .bytes2048: return "2^11"
        case .bytes4096: return "2^12"
        }
    }
}
