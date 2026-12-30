import ASCII
import Byte
import Standard_Library_Extensions
import Testing

@testable import INCITS_4

enum `Swift INCITS.4.CharacterClassification Tests` {}

extension `Swift INCITS.4.CharacterClassification Tests` {
    @Suite
    struct `INCITS classifies ASCII character codes` {
    }
}

private func codes(_ first: ASCII::ASCII.Code, _ last: ASCII::ASCII.Code) -> [ASCII::ASCII.Code] {
    (first.byte.bitPattern...last.byte.bitPattern).map { ASCII::ASCII.Code($0) }
}

extension `Swift INCITS.4.CharacterClassification Tests`.`INCITS classifies ASCII character codes` {
    @Suite
    struct `Whitespace classification recognizes the ASCII whitespace set` {
        @Test(arguments: [
            ASCII::ASCII.Code.sp,
            ASCII::ASCII.Code.htab,
            ASCII::ASCII.Code.lf,
            ASCII::ASCII.Code.cr,
        ])
        func `The predicate recognizes ASCII whitespace characters`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isWhitespace(code.byte))
        }

        @Test(arguments: [
            ASCII::ASCII.Code.A,
            ASCII::ASCII.Code.`0`,
            ASCII::ASCII.Code.nul,
            ASCII::ASCII.Code.exclamationPoint,
        ])
        func `The predicate rejects non-whitespace characters`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isWhitespace(code.byte))
        }
    }

    @Suite
    struct `Control classification recognizes the ASCII control ranges` {
        @Test(
            arguments: codes(.nul, .us)
        )
        func `The predicate recognizes control characters 0x00-0x1F`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isControl(code.byte))
        }

        @Test
        func `The predicate recognizes DEL as control character`() {
            #expect(INCITS.`4`.Classification.isControl(ASCII::ASCII.Code.del.byte))
        }

        @Test(arguments: codes(.sp, .tilde))
        func `The predicate rejects printable characters as control`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isControl(code.byte))
        }
    }

    @Suite
    struct `Digit classification recognizes decimal digits` {
        @Test(
            arguments: codes(.`0`, .`9`)
        )
        func `The predicate recognizes ASCII digits 0-9`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isDigit(code.byte))
        }

        @Test(arguments: [
            ASCII::ASCII.Code.A,
            ASCII::ASCII.Code.a,
            ASCII::ASCII.Code.sp,
            ASCII::ASCII.Code(0x2F),
            ASCII::ASCII.Code(0x3A),
        ])
        func `The predicate rejects non-digit characters`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isDigit(code.byte))
        }
    }

    @Suite
    struct `Letter classification distinguishes ASCII letter cases` {
        @Test(
            arguments: codes(.A, .Z)
        )
        func `The predicate recognizes uppercase letters A-Z`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isLetter(code.byte))
            #expect(INCITS.`4`.Classification.isUppercase(code.byte))
            #expect(!INCITS.`4`.Classification.isLowercase(code.byte))
        }

        @Test(
            arguments: codes(.a, .z)
        )
        func `The predicate recognizes lowercase letters a-z`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isLetter(code.byte))
            #expect(INCITS.`4`.Classification.isLowercase(code.byte))
            #expect(!INCITS.`4`.Classification.isUppercase(code.byte))
        }

        @Test(arguments: [
            ASCII::ASCII.Code.`0`,
            ASCII::ASCII.Code.sp,
            ASCII::ASCII.Code.exclamationPoint,
            ASCII::ASCII.Code(0x40),
            ASCII::ASCII.Code(0x5B),
            ASCII::ASCII.Code(0x60),
            ASCII::ASCII.Code(0x7B),
        ])
        func `The predicate rejects non-letter characters`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isLetter(code.byte))
        }
    }

    @Suite
    struct `Alphanumeric classification accepts letters and digits` {
        @Test(
            arguments:
                codes(.`0`, .`9`)
                + codes(.A, .Z)
                + codes(.a, .z)
        )
        func `The predicate recognizes alphanumeric characters`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isAlphanumeric(code.byte))
        }

        @Test(arguments: [
            ASCII::ASCII.Code.sp,
            ASCII::ASCII.Code.exclamationPoint,
            ASCII::ASCII.Code.lf,
            ASCII::ASCII.Code(0x40),
            ASCII::ASCII.Code(0x5B),
            ASCII::ASCII.Code(0x60),
        ])
        func `The predicate rejects non-alphanumeric characters`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isAlphanumeric(code.byte))
        }
    }

    @Suite
    struct `Visible classification accepts graphic characters` {
        @Test(arguments: codes(.exclamationPoint, .tilde))
        func `The predicate recognizes visible characters 0x21-0x7E`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isVisible(code.byte))
        }

        @Test
        func `The predicate rejects SPACE as visible`() {
            #expect(!INCITS.`4`.Classification.isVisible(ASCII::ASCII.Code.sp.byte))
        }

        @Test(
            arguments: codes(.nul, .us) + [
                ASCII::ASCII.Code.del
            ]
        )
        func `The predicate rejects control characters as visible`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isVisible(code.byte))
        }
    }

    @Suite
    struct `Printable classification includes space and graphic characters` {
        @Test(arguments: codes(.sp, .tilde))
        func `The predicate recognizes printable characters 0x20-0x7E`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isPrintable(code.byte))
        }

        @Test
        func `The predicate includes SPACE as printable`() {
            #expect(INCITS.`4`.Classification.isPrintable(ASCII::ASCII.Code.sp.byte))
        }

        @Test(
            arguments: codes(.nul, .us) + [
                ASCII::ASCII.Code.del
            ]
        )
        func `The predicate rejects control characters as printable`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isPrintable(code.byte))
        }
    }

    @Suite
    struct `Hexadecimal classification accepts decimal digits and letters A through F` {
        @Test(
            arguments: codes(.`0`, .`9`)
        )
        func `The predicate recognizes hex digits 0-9`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isHexDigit(code.byte))
        }

        @Test(
            arguments: codes(.A, .F)
        )
        func `The predicate recognizes hex digits A-F`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isHexDigit(code.byte))
        }

        @Test(
            arguments: codes(.a, .f)
        )
        func `The predicate recognizes hex digits a-f`(code: ASCII::ASCII.Code) {
            #expect(INCITS.`4`.Classification.isHexDigit(code.byte))
        }

        @Test(arguments: [
            ASCII::ASCII.Code.G,
            ASCII::ASCII.Code.g,
            ASCII::ASCII.Code.Z,
            ASCII::ASCII.Code.z,
            ASCII::ASCII.Code.sp,
        ])
        func `The predicate rejects non-hex characters`(code: ASCII::ASCII.Code) {
            #expect(!INCITS.`4`.Classification.isHexDigit(code.byte))
        }
    }

    @Suite
    struct `Character classifications obey their logical relationships` {
        @Test
        func `Control and printable are mutually exclusive`() {
            for code in codes(.nul, .del) {
                let isControl = INCITS.`4`.Classification.isControl(code.byte)
                let isPrintable = INCITS.`4`.Classification.isPrintable(code.byte)
                #expect(
                    isControl != isPrintable,
                    "Byte \(code.underlying) should be either control or printable, not both"
                )
            }
        }

        @Test
        func `Every ASCII byte is either control or printable`() {
            for code in codes(.nul, .del) {
                let isControl = INCITS.`4`.Classification.isControl(code.byte)
                let isPrintable = INCITS.`4`.Classification.isPrintable(code.byte)
                #expect(
                    isControl || isPrintable,
                    "Byte \(code.underlying) must be either control or printable"
                )
            }
        }

        @Test
        func `Uppercase and lowercase are mutually exclusive`() {
            for code in codes(.nul, .del) {
                let isUpper = INCITS.`4`.Classification.isUppercase(code.byte)
                let isLower = INCITS.`4`.Classification.isLowercase(code.byte)
                #expect(
                    !(isUpper && isLower),
                    "Byte \(code.underlying) cannot be both uppercase and lowercase"
                )
            }
        }

        @Test
        func `Letter implies alphanumeric`() {
            for code in codes(.nul, .del) {
                if INCITS.`4`.Classification.isLetter(code.byte) {
                    #expect(INCITS.`4`.Classification.isAlphanumeric(code.byte))
                }
            }
        }

        @Test
        func `Digit implies alphanumeric`() {
            for code in codes(.nul, .del) {
                if INCITS.`4`.Classification.isDigit(code.byte) {
                    #expect(INCITS.`4`.Classification.isAlphanumeric(code.byte))
                }
            }
        }
    }

    @Suite
    struct `Classification ranges include exactly their boundary values` {
        @Test
        func `Digit boundaries are precise`() {
            #expect(!INCITS.`4`.Classification.isDigit(Byte(bitPattern: 0x2F)))
            #expect(INCITS.`4`.Classification.isDigit(Byte(bitPattern: 0x30)))
            #expect(INCITS.`4`.Classification.isDigit(Byte(bitPattern: 0x39)))
            #expect(!INCITS.`4`.Classification.isDigit(Byte(bitPattern: 0x3A)))
        }

        @Test
        func `Letter boundaries are precise`() {
            #expect(!INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x40)))
            #expect(INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x41)))
            #expect(INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x5A)))
            #expect(!INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x5B)))
            #expect(!INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x60)))
            #expect(INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x61)))
            #expect(INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x7A)))
            #expect(!INCITS.`4`.Classification.isLetter(Byte(bitPattern: 0x7B)))
        }

        @Test
        func `Visible boundaries are precise`() {
            #expect(!INCITS.`4`.Classification.isVisible(Byte(bitPattern: 0x20)))
            #expect(INCITS.`4`.Classification.isVisible(Byte(bitPattern: 0x21)))
            #expect(INCITS.`4`.Classification.isVisible(Byte(bitPattern: 0x7E)))
            #expect(!INCITS.`4`.Classification.isVisible(Byte(bitPattern: 0x7F)))
        }

        @Test
        func `Printable boundaries are precise`() {
            #expect(!INCITS.`4`.Classification.isPrintable(Byte(bitPattern: 0x1F)))
            #expect(INCITS.`4`.Classification.isPrintable(Byte(bitPattern: 0x20)))
            #expect(INCITS.`4`.Classification.isPrintable(Byte(bitPattern: 0x7E)))
            #expect(!INCITS.`4`.Classification.isPrintable(Byte(bitPattern: 0x7F)))
        }
    }
}
