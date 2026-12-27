extension IETF.RFC.`6066`.Wire {
    enum Error: Swift.Error, Sendable, Equatable {
        case truncated

        case trailingData(_ remaining: Int)
    }
}
