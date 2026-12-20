public import Domain

extension IETF.RFC.`6761` {

    @frozen public struct Name: Hashable, Sendable {

        public let domain: Domain

        public let section: String

        public let resolution: Resolution

        init(unchecked literal: String, section: String, resolution: Resolution) {
            do throws(Domain.Error) {
                self.domain = try Domain(literal)
            } catch {
                preconditionFailure("RFC 6761 names a domain that is not one: \(literal)")
            }
            self.section = section
            self.resolution = resolution
        }
    }
}

extension IETF.RFC.`6761`.Name {

    public static let test = Self(unchecked: "test", section: "6.2", resolution: .ordinary)

    public static let localhost = Self(unchecked: "localhost", section: "6.3", resolution: .loopback)

    public static let invalid = Self(unchecked: "invalid", section: "6.4", resolution: .negative)
}

extension IETF.RFC.`6761`.Name {

    public func contains(_ host: some StringProtocol) -> Bool {
        var name = Substring(host).utf8[...]
        if name.last == Self.period { name = name.dropLast() }
        let own = domain.name.utf8
        guard name.count >= own.count else { return false }
        let tail = name.suffix(own.count)
        for (a, b) in zip(tail, own) where Self.folded(a) != b { return false }
        guard name.count > own.count else { return true }
        return name[name.index(before: tail.startIndex)] == Self.period
    }

    static let period = UInt8(ascii: ".")

    static func folded(_ byte: UInt8) -> UInt8 {
        (UInt8(ascii: "A")...UInt8(ascii: "Z")).contains(byte) ? byte | 0x20 : byte
    }
}

extension IETF.RFC.`6761`.Name: CustomStringConvertible {

    public var description: String { domain.name + "." }
}
