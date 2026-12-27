internal import Binary
internal import IETF_RFC

extension IETF.RFC.`6066`.Wire {
    struct Reader {
        private let bytes: [Byte]

        private(set) var index: Int

        init(_ bytes: [Byte]) {
            self.bytes = bytes
            self.index = 0
        }
    }
}

extension IETF.RFC.`6066`.Wire.Reader {
    var remaining: Int { bytes.count &- index }

    var isAtEnd: Bool { index >= bytes.count }

    @inline(__always) mutating func next() -> UInt8? {
        guard index >= 0, index < bytes.count else { return nil }
        let byte = bytes[index].bitPattern
        index &+= 1
        return byte
    }

    mutating func byte() throws(IETF.RFC.`6066`.Wire.Error) -> UInt8 {
        guard let byte = next() else { throw .truncated }
        return byte
    }

    mutating func uint16() throws(IETF.RFC.`6066`.Wire.Error) -> UInt16 {
        let hi = try byte()
        let lo = try byte()
        return (UInt16(hi) << 8) | UInt16(lo)
    }

    mutating func uint24() throws(IETF.RFC.`6066`.Wire.Error) -> Int {
        let hi = try byte()
        let lo = try uint16()
        return (Int(hi) << 16) | Int(lo)
    }

    mutating func take(_ count: Int) throws(IETF.RFC.`6066`.Wire.Error) -> [Byte] {
        let end = index &+ count
        guard index >= 0, index <= end, end <= bytes.count else { throw .truncated }
        let taken = Array(bytes[index..<end])
        index = end
        return taken
    }

    mutating func vector16() throws(IETF.RFC.`6066`.Wire.Error) -> [Byte] {
        let count = Int(try uint16())
        return try take(count)
    }

    mutating func vector24() throws(IETF.RFC.`6066`.Wire.Error) -> [Byte] {
        let count = try uint24()
        return try take(count)
    }

    func expectEnd() throws(IETF.RFC.`6066`.Wire.Error) {
        guard isAtEnd else { throw .trailingData(remaining) }
    }
}
