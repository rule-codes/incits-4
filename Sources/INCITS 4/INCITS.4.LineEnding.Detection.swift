public import Byte
import Standard_Library_Extensions

extension INCITS.`4`.LineEnding {

    public enum Detection {}
}

extension INCITS.`4`.LineEnding.Detection {

    @inlinable
    public static func detect<S: StringProtocol>(
        _ string: S
    ) -> INCITS.`4`.FormatEffectors.Line.Ending? {
        let cr = ASCII::ASCII.Code.cr.byte
        let lf = ASCII::ASCII.Code.lf.byte
        var hasCR = false
        var hasLF = false
        var afterCR = false
        for byte in string.utf8.lazy.map(Byte.init(bitPattern:)) {
            if afterCR && byte == lf { return .crlf }
            afterCR = byte == cr
            if afterCR {
                hasCR = true
            } else if byte == lf {
                hasLF = true
            }
        }
        if hasCR { return .cr }
        if hasLF { return .lf }
        return nil
    }

    @inlinable
    public static func hasMixedLineEndings<S: StringProtocol>(_ string: S) -> Bool {
        let cr = ASCII::ASCII.Code.cr.byte
        let lf = ASCII::ASCII.Code.lf.byte
        var hasCRLF = false
        var hasStandaloneCR = false
        var hasStandaloneLF = false
        var afterCR = false
        for byte in string.utf8.lazy.map(Byte.init(bitPattern:)) {
            if afterCR {
                afterCR = false
                if byte == lf {
                    hasCRLF = true
                    continue
                }
                hasStandaloneCR = true
            }
            if byte == cr {
                afterCR = true
            } else if byte == lf {
                hasStandaloneLF = true
            }
        }
        if afterCR { hasStandaloneCR = true }
        var kinds = 0
        if hasCRLF { kinds += 1 }
        if hasStandaloneCR { kinds += 1 }
        if hasStandaloneLF { kinds += 1 }
        return kinds > 1
    }
}
