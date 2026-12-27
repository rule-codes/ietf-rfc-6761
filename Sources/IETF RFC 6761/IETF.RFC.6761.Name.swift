extension IETF.RFC.`6761` {

    @frozen public struct Name: Hashable {

        public let name: String

        public let section: String

        public let resolution: Resolution
    }
}

extension IETF.RFC.`6761`.Name {

    public static let test = Self(name: "test", section: "6.2", resolution: .ordinary)

    public static let localhost = Self(name: "localhost", section: "6.3", resolution: .loopback)

    public static let invalid = Self(name: "invalid", section: "6.4", resolution: .negative)
}

extension IETF.RFC.`6761`.Name {

    public func contains(_ host: some StringProtocol) -> Bool {
        var rest = Substring(host).utf8
        if rest.last == Self.period { rest = rest.dropLast() }
        for byte in name.utf8.reversed() {
            guard let last = rest.popLast(), Self.folded(last) == byte else { return false }
        }
        return rest.last.map { $0 == Self.period } ?? true
    }

    static let period = UInt8(ascii: ".")

    static func folded(_ byte: UInt8) -> UInt8 {
        (0x41...0x5A).contains(byte) ? byte | 0x20 : byte
    }
}

extension IETF.RFC.`6761`.Name: CustomStringConvertible {

    public var description: String { name + "." }
}
