extension IETF.RFC.`6761` {

    @frozen public enum Resolution: Hashable, Sendable {
        case ordinary
        case loopback
        case negative
    }
}
