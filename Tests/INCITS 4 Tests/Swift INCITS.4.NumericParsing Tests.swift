import ASCII
import Byte
import Standard_Library_Extensions
import Testing

@testable import INCITS_4

enum `Swift INCITS.4.NumericParsing Tests` {}

extension `Swift INCITS.4.NumericParsing Tests` {
    @Suite
    struct `ASCII digit values decode decimal and hexadecimal characters` {
    }
}

extension `Swift INCITS.4.NumericParsing Tests`.`ASCII digit values decode decimal and hexadecimal characters` {
    @Suite
    struct `Decimal digit values decode zero through nine` {
        @Test
        func `Digit decoding parses digit '0' as 0`() {
            #expect(ASCII.Decimal.value(ASCII.Code.`0`) == 0)
        }

        @Test
        func `Digit decoding parses digit '1' as 1`() {
            #expect(ASCII.Decimal.value(ASCII.Code.`1`) == 1)
        }

        @Test
        func `Digit decoding parses digit '9' as 9`() {
            #expect(ASCII.Decimal.value(ASCII.Code.`9`) == 9)
        }

        @Test
        func `Digit decoding parses all digits 0-9 correctly`() {
            let digits: [(ASCII.Code, UInt8)] = [
                (ASCII.Code.`0`, 0),
                (ASCII.Code.`1`, 1),
                (ASCII.Code.`2`, 2),
                (ASCII.Code.`3`, 3),
                (ASCII.Code.`4`, 4),
                (ASCII.Code.`5`, 5),
                (ASCII.Code.`6`, 6),
                (ASCII.Code.`7`, 7),
                (ASCII.Code.`8`, 8),
                (ASCII.Code.`9`, 9),
            ]

            for (digit, expectedValue) in digits {
                #expect(ASCII.Decimal.value(digit) == expectedValue)
            }
        }

        @Test(arguments: [
            ASCII.Code.A,
            ASCII.Code.a,
            ASCII.Code.sp,
            ASCII.Code.slash,
            ASCII.Code.colon,
        ])
        func `Digit decoding returns nil for non-digit bytes`(code: ASCII.Code) {
            #expect(ASCII.Decimal.value(code) == nil)
        }
    }

    @Suite
    struct `Hexadecimal digit values decode zero through fifteen` {
        @Test
        func `Digit decoding parses hex digit '0' as 0`() {
            #expect(ASCII.Hexadecimal.value(ASCII.Code.`0`) == 0)
        }

        @Test
        func `Digit decoding parses hex digit '9' as 9`() {
            #expect(ASCII.Hexadecimal.value(ASCII.Code.`9`) == 9)
        }

        @Test
        func `Digit decoding parses hex digit 'A' as 10`() {
            #expect(ASCII.Hexadecimal.value(ASCII.Code.A) == 10)
        }

        @Test
        func `Digit decoding parses hex digit 'F' as 15`() {
            #expect(ASCII.Hexadecimal.value(ASCII.Code.F) == 15)
        }

        @Test
        func `Digit decoding parses hex digit 'a' as 10`() {
            #expect(ASCII.Hexadecimal.value(ASCII.Code.a) == 10)
        }

        @Test
        func `Digit decoding parses hex digit 'f' as 15`() {
            #expect(ASCII.Hexadecimal.value(ASCII.Code.f) == 15)
        }

        @Test
        func `Digit decoding parses all decimal digits 0-9`() {
            for i in (UInt8(0)...UInt8(9)) {
                let digitByte = 0x30 + i
                #expect(ASCII.Hexadecimal.value(ASCII.Code(digitByte)) == i)
            }
        }

        @Test
        func `Digit decoding parses all uppercase hex letters A-F`() {
            for i in (UInt8(0)...UInt8(5)) {
                let letterByte = 0x41 + i
                #expect(ASCII.Hexadecimal.value(ASCII.Code(letterByte)) == 10 + i)
            }
        }

        @Test
        func `Digit decoding parses all lowercase hex letters a-f`() {
            for i in (UInt8(0)...UInt8(5)) {
                let letterByte = 0x61 + i
                #expect(ASCII.Hexadecimal.value(ASCII.Code(letterByte)) == 10 + i)
            }
        }

        @Test(arguments: [
            ASCII.Code.G,
            ASCII.Code.g,
            ASCII.Code.Z,
            ASCII.Code.z,
            ASCII.Code.sp,
            ASCII.Code.lf,
        ])
        func `Digit decoding returns nil for non-hex bytes`(code: ASCII.Code) {
            #expect(ASCII.Hexadecimal.value(code) == nil)
        }
    }

    @Suite
    struct `Digit conversion preserves every representable digit value` {
        @Test
        func `Decimal digits preserve values zero through nine`() {
            for value in (UInt8(0)...UInt8(9)) {
                let digitByte = 0x30 + value
                let parsed = ASCII.Decimal.value(ASCII.Code(digitByte))
                #expect(parsed == value)
            }
        }

        @Test
        func `Uppercase hexadecimal digits preserve values zero through fifteen`() {
            let hexChars: [ASCII.Code] = [
                ASCII.Code.`0`,
                ASCII.Code.`1`,
                ASCII.Code.`2`,
                ASCII.Code.`3`,
                ASCII.Code.`4`,
                ASCII.Code.`5`,
                ASCII.Code.`6`,
                ASCII.Code.`7`,
                ASCII.Code.`8`,
                ASCII.Code.`9`,
                ASCII.Code.A,
                ASCII.Code.B,
                ASCII.Code.C,
                ASCII.Code.D,
                ASCII.Code.E,
                ASCII.Code.F,
            ]

            for (index, hexChar) in hexChars.enumerated() {
                let parsed = ASCII.Hexadecimal.value(hexChar)
                #expect(parsed == UInt8(index))
            }
        }

        @Test
        func `Lowercase hexadecimal digits preserve values zero through fifteen`() {
            let hexChars: [ASCII.Code] = [
                ASCII.Code.`0`,
                ASCII.Code.`1`,
                ASCII.Code.`2`,
                ASCII.Code.`3`,
                ASCII.Code.`4`,
                ASCII.Code.`5`,
                ASCII.Code.`6`,
                ASCII.Code.`7`,
                ASCII.Code.`8`,
                ASCII.Code.`9`,
                ASCII.Code.a,
                ASCII.Code.b,
                ASCII.Code.c,
                ASCII.Code.d,
                ASCII.Code.e,
                ASCII.Code.f,
            ]

            for (index, hexChar) in hexChars.enumerated() {
                let parsed = ASCII.Hexadecimal.value(hexChar)
                #expect(parsed == UInt8(index))
            }
        }
    }

    @Suite
    struct `Hexadecimal letter cases decode to the same values` {
        @Test
        func `Uppercase and lowercase hex letters parse to same value`() {
            for i in (UInt8(0)...UInt8(5)) {
                let upperByte = 0x41 + i
                let lowerByte = 0x61 + i

                let upperValue = ASCII.Hexadecimal.value(ASCII.Code(upperByte))
                let lowerValue = ASCII.Hexadecimal.value(ASCII.Code(lowerByte))

                #expect(upperValue == lowerValue)
                #expect(upperValue == 10 + i)
            }
        }
    }
}
