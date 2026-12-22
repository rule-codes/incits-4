public import INCITS

extension INCITS {
    @frozen public enum `41986` {}
}

extension INCITS.`41986` {

    public typealias Case = ASCII::ASCII.Case
}

extension INCITS.`41986` {

    public static var whitespaces: Set<ASCII::ASCII.Code> {
        ASCII::ASCII.whitespaces
    }
}
