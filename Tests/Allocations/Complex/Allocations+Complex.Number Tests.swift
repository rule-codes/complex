#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Complex
    import Testing

    extension Allocations {
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let number: Complex.Number<Swift.Double> = .init(1.5, -2.25)

        @Test
        func `Complex.Number.debugDescription writes the scalar's type name and both parts`() {
            // CEILING: the scalar's type name, the text of each part and the result are each a string.
            Self.record("Complex.Number.debugDescription", expected: 3) {
                Benchmark.consume(Self.number.debugDescription)
            }
        }
    }
#endif
