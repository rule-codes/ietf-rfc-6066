extension IETF.RFC.`6066`.ServerNameList.Acknowledgement {
    @frozen public enum Error: Swift.Error, Equatable {
        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`6066`.ServerNameList.Acknowledgement.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .trailingData(let remaining):
            return "TLS server_name server response must be empty, found \(remaining) bytes"
        }
    }
}

extension IETF.RFC.`6066`.ServerNameList.Acknowledgement.Error: Swift.Hashable {}
