extension IETF.RFC.`6761` {

    @frozen public enum Resolution: Hashable {
        case ordinary
        case loopback
        case negative
    }
}
