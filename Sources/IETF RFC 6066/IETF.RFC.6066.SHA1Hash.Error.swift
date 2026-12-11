extension IETF.RFC.`6066`.SHA1Hash {
    @frozen public enum Error: Swift.Error, Sendable, Equatable {
        case invalidLength(_ length: Int)
    }
}

extension IETF.RFC.`6066`.SHA1Hash.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .invalidLength(let length):
            return "TLS SHA1Hash must be exactly 20 bytes, found \(length)"
        }
    }
}
