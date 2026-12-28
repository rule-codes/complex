#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Complex
    import Foundation
    import Tagged
    import Testing

    extension Allocations {
        static let number: Complex.Number<Swift.Double> = .init(1.5, -2.25)

        @Test
        func `Complex.Number.debugDescription writes the scalar's type name and both parts`() {
            // CEILING: the scalar's type name, the text of each part and the result are each a string.
            Self.record("Complex.Number.debugDescription", expected: 3) {
                Benchmark.consume(Self.number.debugDescription)
            }
        }

        static let modulus = Complex.Number<Swift.Double>.Modulus.Value(_unchecked: 2.5)
        static let encodedNumber = Data("[1.5,-2.25]".utf8)

        @Test
        func `Real and Imaginary debugDescription write one part`() {
            Self.record("Complex.Real.debugDescription", expected: 0) {
                Benchmark.consume(Self.number.real.debugDescription)
            }
            Self.record("Complex.Imaginary.debugDescription", expected: 1) {
                Benchmark.consume(Self.number.imaginary.debugDescription)
            }
        }

        @Test
        func `modulus arithmetic keeps its value without an allocation`() {
            Self.record("Tagged.+(_:_:)", expected: 0) {
                Benchmark.consume((Self.modulus + Self.modulus).underlying)
            }
            Self.record("Tagged.-(_:_:)", expected: 0) {
                Benchmark.consume((Self.modulus - Self.modulus).underlying)
            }
            Self.record("Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume((Self.modulus * Self.modulus).underlying)
            }
            Self.record("Tagged./(_:_:)", expected: 0) {
                Benchmark.consume((Self.modulus / Self.modulus).underlying)
            }
        }

        @Test
        func `Complex.Number encode and decode by hand`() {
            let encoder = JSONEncoder()
            // CEILING: what JSONEncoder and its unkeyed container allocate for two numbers.
            Self.record("Complex.Number.encode(to:)", expected: 9) {
                do { Benchmark.consume(try encoder.encode(Self.number)) } catch {}
            }
            let decoder = JSONDecoder()
            // CEILING: what JSONDecoder and its unkeyed container allocate for two numbers.
            Self.record("Complex.Number.init(from:)", expected: 14) {
                do { Benchmark.consume(try decoder.decode(Complex.Number<Swift.Double>.self, from: Self.encodedNumber)) } catch {}
            }
        }
    }
#endif
