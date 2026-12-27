import IETF_RFC_6761
import Testing

enum `IETF.RFC.6761 Tests` {}

extension `IETF.RFC.6761 Tests` {
    @Suite
    struct `RFC 6761 Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

func name(_ host: String) -> IETF.RFC.`6761`.Name? {
    IETF.RFC.`6761`.name(containing: host)
}

extension `IETF.RFC.6761 Tests`.`RFC 6761 Tests`.Unit {

    @Test
    func `Section 6.1 reserves the reverse zones of the private addresses`() {
        var zones = ["10.in-addr.arpa", "168.192.in-addr.arpa"]
        for octet in 16...31 { zones.append("\(octet).172.in-addr.arpa") }
        for zone in zones {
            #expect(name(zone)?.section == "6.1", "\(zone)")
            #expect(name("4.3.2.\(zone)")?.name == zone, "\(zone)")
            #expect(name(zone)?.resolution == .ordinary, "\(zone)")
        }
        #expect(name("15.172.in-addr.arpa") == nil)
        #expect(name("32.172.in-addr.arpa") == nil)
    }

    @Test
    func `Section 6.2 reserves test`() {
        #expect(name("test") == .test)
        #expect(name("www.example.test") == .test)
        #expect(IETF.RFC.`6761`.Name.test.section == "6.2")
        #expect(IETF.RFC.`6761`.Name.test.resolution == .ordinary)
    }

    @Test
    func `Section 6.3 reserves localhost, which resolves to the loopback address`() {
        #expect(name("localhost") == .localhost)
        #expect(name("api.localhost") == .localhost)
        #expect(IETF.RFC.`6761`.Name.localhost.section == "6.3")
        #expect(IETF.RFC.`6761`.Name.localhost.resolution == .loopback)
    }

    @Test
    func `Section 6.4 reserves invalid, which never resolves`() {
        #expect(name("invalid") == .invalid)
        #expect(name("host.invalid") == .invalid)
        #expect(IETF.RFC.`6761`.Name.invalid.section == "6.4")
        #expect(IETF.RFC.`6761`.Name.invalid.resolution == .negative)
    }

    @Test
    func `Section 6.5 reserves the example domains`() {
        for domain in ["example", "example.com", "example.net", "example.org"] {
            #expect(name(domain)?.name == domain, "\(domain)")
            #expect(name("www.\(domain)")?.name == domain, "\(domain)")
            #expect(name(domain)?.section == "6.5", "\(domain)")
            #expect(name(domain)?.resolution == .ordinary, "\(domain)")
        }
    }

    @Test
    func `The table holds every name of Section 6, in the order of the document`() {
        #expect(IETF.RFC.`6761`.names.count == 25)
        let sections = IETF.RFC.`6761`.names.map(\.section)
        #expect(sections == sections.sorted())
    }

    @Test
    func `A name is written as a fully qualified name`() {
        #expect(IETF.RFC.`6761`.Name.localhost.description == "localhost.")
    }
}

extension `IETF.RFC.6761 Tests`.`RFC 6761 Tests`.`Edge Case` {

    @Test
    func `Case does not matter`() {
        #expect(name("LocalHost") == .localhost)
        #expect(name("WWW.EXAMPLE.COM")?.name == "example.com")
    }

    @Test
    func `Only a letter has a second case`() {
        #expect(name("AMZN.INVALID") == .invalid)
        #expect(name("api\u{0E}localhost") == nil)
        #expect(name("1\u{10}.in-addr.arpa") == nil)
        #expect(name("10.in\u{0D}addr.arpa") == nil)
    }

    @Test
    func `A trailing period is the root and does not matter`() {
        #expect(name("localhost.") == .localhost)
        #expect(name("a.b.localhost.") == .localhost)
    }

    @Test
    func `A name is matched on whole labels`() {
        #expect(name("notlocalhost") == nil)
        #expect(name("localhost.com") == nil)
        #expect(name("my-test") == nil)
        #expect(name("example.com.au") == nil)
        #expect(name("") == nil)
        #expect(name(".") == nil)
        #expect(name("localhost..") == nil)
    }

    @Test
    func `No reserved name lies within another, so a host has one answer`() {
        for reserved in IETF.RFC.`6761`.names {
            #expect(IETF.RFC.`6761`.names.filter { $0.contains(reserved.name) } == [reserved])
        }
    }

    @Test
    func `The most specific name is the answer`() {
        #expect(name("example.com")?.name == "example.com")
        #expect(name("example")?.name == "example")
    }
}
