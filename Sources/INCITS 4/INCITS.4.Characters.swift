extension INCITS.`4` {

    @frozen public enum Characters {}
}

extension INCITS.`4`.Characters {

    public static let whitespaces: Set<Character> = {
        var set = Set(
            INCITS.`4`.whitespaces.map {
                Character(UnicodeScalar($0.underlying))
            }
        )
        set.insert(Character("\r\n"))
        return set
    }()

    public static func isWhitespace(_ char: Character) -> Bool {
        char.utf8.allSatisfy { byte in
            byte < 0x80 && INCITS.`4`.whitespaces.contains(.init(byte))
        }
    }
}
