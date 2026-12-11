extension IETF.RFC.`6066`.Wire {
    enum Error: Swift.Error, Sendable, Equatable {
        case truncated

        case lengthOverflow

        case trailingData(_ remaining: Int)
    }
}
