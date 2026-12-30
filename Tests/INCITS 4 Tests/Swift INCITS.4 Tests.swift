import ASCII
import Byte
import Standard_Library_Extensions
import Testing

@testable import INCITS_4

enum `Swift INCITS.4 Tests` {}

extension `Swift INCITS.4 Tests` {
    @Suite
    struct `INCITS exposes ASCII whitespace and case constants` {
        @Test
        func `Whitespaces set contains exactly 4 characters`() {
            #expect(INCITS.`4`.whitespaces.count == 4)
        }

        @Test
        func `Whitespaces contains SPACE, TAB, LF, CR`() {
            #expect(INCITS.`4`.whitespaces.contains(ASCII::ASCII.Code.sp))
            #expect(INCITS.`4`.whitespaces.contains(ASCII::ASCII.Code.htab))
            #expect(INCITS.`4`.whitespaces.contains(ASCII::ASCII.Code.lf))
            #expect(INCITS.`4`.whitespaces.contains(ASCII::ASCII.Code.cr))
        }

        @Test
        func `CRLF sequence is correct`() {
            #expect(ASCII::ASCII.Code.crlf == [.cr, .lf])
        }

        @Test
        func `The cases of a letter are 0x20 apart`() {

            #expect(
                ASCII.Code.a.underlying &- ASCII.Code.A.underlying
                    == 0x20
            )
        }
    }
}
