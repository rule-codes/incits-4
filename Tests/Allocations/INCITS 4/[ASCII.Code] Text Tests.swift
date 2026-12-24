#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import INCITS_4
    import Testing

    extension Allocations {
        @Test
        func `[ASCII.Code](ascii:) from text makes the one array it returns`() {
            Self.record("[ASCII::ASCII.Code].init(ascii: some StringProtocol)", expected: 1) {
                Benchmark.consume([ASCII::ASCII.Code](ascii: "a"))
            }
        }
    }
#endif
