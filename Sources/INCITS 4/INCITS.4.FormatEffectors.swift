public import Byte

extension INCITS.`4` {
    public enum FormatEffectors {}

    public static func normalized<C: Swift::Collection>(
        _ bytes: C,
        to lineEnding: FormatEffectors.Line.Ending
    ) -> [Byte] where C.Element == Byte {
        ASCII::ASCII.normalized(bytes, to: lineEnding)
    }
}
