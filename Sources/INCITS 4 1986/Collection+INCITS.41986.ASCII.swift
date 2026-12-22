extension Swift::Collection where Element == ASCII::ASCII.Code {

    @inlinable
    public var ascii: INCITS.`41986`.ASCII<Self> {
        INCITS.`41986`.ASCII(self)
    }
}
