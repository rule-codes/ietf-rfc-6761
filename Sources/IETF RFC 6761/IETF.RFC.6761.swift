import Domain
public import IETF_RFC

extension IETF.RFC {
    @frozen public enum `6761` {}
}

extension IETF.RFC.`6761` {

    public static let names: [Name] = [
        Name(unchecked: "10.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "16.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "17.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "18.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "19.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "20.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "21.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "22.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "23.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "24.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "25.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "26.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "27.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "28.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "29.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "30.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "31.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(unchecked: "168.192.in-addr.arpa", section: "6.1", resolution: .ordinary),
        .test,
        .localhost,
        .invalid,
        Name(unchecked: "example", section: "6.5", resolution: .ordinary),
        Name(unchecked: "example.com", section: "6.5", resolution: .ordinary),
        Name(unchecked: "example.net", section: "6.5", resolution: .ordinary),
        Name(unchecked: "example.org", section: "6.5", resolution: .ordinary),
    ]

    public static func name(containing host: some StringProtocol) -> Name? {
        var best: Name?
        for name in names where name.contains(host) {
            if let current = best, current.domain.name.utf8.count >= name.domain.name.utf8.count { continue }
            best = name
        }
        return best
    }
}
