import Standard_Library_Extensions

extension Set {

    public static var ascii: INCITS.`41986`.Characters.Type {
        INCITS.`41986`.Characters.self
    }
}

extension Set where Element == ASCII::ASCII.Code {

    public static var whitespaces: Set<ASCII::ASCII.Code> { INCITS.`41986`.whitespaces }
}
