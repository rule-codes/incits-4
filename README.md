# incits-4

An independent implementation of INCITS 4. Not affiliated with, endorsed by or certified by INCITS.

Use this package when you want US-ASCII operations, named after INCITS 4-1986, on Swift strings, substrings and arrays of ASCII.Code: checking that text is ASCII, classifying it, changing the case of its letters, detecting its line endings and splitting it into lines.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/incits-4", branch: "main")`
- `.product(name: "INCITS 4", package: "incits-4")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `INCITS 4` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### INCITS_4

- `Array.ASCII` (enum)
- `INCITS.4` (enum)
- `INCITS.4.ASCII` (struct)
- `INCITS.4.ASCII.LineRange` (typealias)
- `INCITS.4.Case` (typealias)
- `INCITS.4.Character` (typealias)
- `INCITS.4.Characters` (enum)
- `INCITS.4.Classification` (typealias)
- `INCITS.4.FormatEffectors` (enum)
- `INCITS.4.FormatEffectors.Line` (typealias)
- `INCITS.4.LineEnding` (enum)
- `INCITS.4.LineEnding.Detection` (enum)
- `INCITS.4.Numeric` (enum)
- `INCITS.4.Numeric.Decimal` (typealias)
- `INCITS.4.Numeric.Hexadecimal` (typealias)
- `INCITS.4.SPACE` (typealias)
- `INCITS.4.Text` (enum)
- `INCITS.4.Text.Classification` (enum)
- `StringProtocol.ASCII` (typealias)
