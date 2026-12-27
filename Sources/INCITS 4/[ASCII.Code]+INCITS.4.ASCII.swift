import ASCII
import Standard_Library_Extensions

extension [ASCII::ASCII.Code] {

    public static var ascii: ASCII.Type {
        ASCII.self
    }

    public enum ASCII {}
}

extension [ASCII::ASCII.Code] {

    public init?(ascii s: some StringProtocol) {
        var codes: [ASCII::ASCII.Code] = []
        codes.reserveCapacity(s.utf8.count)
        for byte in s.utf8 {
            guard byte < 0x80 else { return nil }
            codes.append(ASCII::ASCII.Code(byte))
        }
        self = codes
    }

    public init(ascii lineEnding: INCITS.`4`.FormatEffectors.Line.Ending) {
        switch lineEnding {
        case .lf: self = [.lf]
        case .cr: self = [.cr]
        case .crlf: self = Self.ascii.crlf
        }
    }
}

extension [ASCII::ASCII.Code].ASCII {

    public static var crlf: [ASCII::ASCII.Code] {
        [.cr, .lf]
    }

    public static var whitespaces: Set<ASCII::ASCII.Code> {
        INCITS.`4`.whitespaces
    }
}
