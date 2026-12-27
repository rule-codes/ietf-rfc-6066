internal import Binary
internal import IETF_RFC_9846

extension IETF.RFC.`6066`.Wire {
    static func sum(_ lhs: Int, _ rhs: Int) -> Int {
        let (sum, overflow) = lhs.addingReportingOverflow(rhs)
        return overflow ? .max : sum
    }

    static func length<Element>(of elements: [Element], _ length: (Element) -> Int) -> Int {
        var total = 0
        for element in elements {
            let (sum, overflow) = total.addingReportingOverflow(length(element))
            guard !overflow else { return .max }
            total = sum
        }
        return total
    }

    static func appendLength16<Buffer: RangeReplaceableCollection>(
        _ length: Int,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        UInt16(truncatingIfNeeded: length).bytes(into: &buffer, endianness: .big)
    }

    static func appendVector16<Buffer: RangeReplaceableCollection>(
        _ bytes: [Byte],
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        appendLength16(bytes.count, into: &buffer)
        buffer.append(contentsOf: bytes)
    }

    static func appendVector24<Buffer: RangeReplaceableCollection>(
        _ bytes: [Byte],
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`9846`.Wire.appendUInt24(UInt32(truncatingIfNeeded: bytes.count), into: &buffer)
        buffer.append(contentsOf: bytes)
    }
}
