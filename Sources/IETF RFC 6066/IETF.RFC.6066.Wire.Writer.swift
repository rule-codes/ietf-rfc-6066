internal import Binary
internal import IETF_RFC_8446

extension IETF.RFC.`6066`.Wire {
    static func appendVector16<Buffer: RangeReplaceableCollection>(
        _ bytes: [Byte],
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        UInt16(bytes.count).bytes(into: &buffer, endianness: .big)
        buffer.append(contentsOf: bytes)
    }

    static func appendVector24<Buffer: RangeReplaceableCollection>(
        _ bytes: [Byte],
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`8446`.Wire.appendUInt24(UInt32(bytes.count), into: &buffer)
        buffer.append(contentsOf: bytes)
    }
}
