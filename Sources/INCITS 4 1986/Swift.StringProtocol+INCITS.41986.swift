extension Swift.StringProtocol {
    public typealias ASCII = INCITS.`41986`.ASCII<Self>

    public static var ascii: ASCII.Type {
        ASCII.self
    }

    @inlinable
    public var ascii: ASCII {
        INCITS.`41986`.ASCII(self)
    }
}
