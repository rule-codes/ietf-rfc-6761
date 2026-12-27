public import IETF_RFC

extension IETF.RFC {
    public enum `6761` {}
}

extension IETF.RFC.`6761` {

    public static let names: [Name] = [
        Name(name: "10.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "16.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "17.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "18.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "19.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "20.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "21.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "22.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "23.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "24.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "25.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "26.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "27.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "28.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "29.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "30.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "31.172.in-addr.arpa", section: "6.1", resolution: .ordinary),
        Name(name: "168.192.in-addr.arpa", section: "6.1", resolution: .ordinary),
        .test,
        .localhost,
        .invalid,
        Name(name: "example", section: "6.5", resolution: .ordinary),
        Name(name: "example.com", section: "6.5", resolution: .ordinary),
        Name(name: "example.net", section: "6.5", resolution: .ordinary),
        Name(name: "example.org", section: "6.5", resolution: .ordinary),
    ]

    public static func name(containing host: some StringProtocol) -> Name? {
        names.first { $0.contains(host) }
    }
}
