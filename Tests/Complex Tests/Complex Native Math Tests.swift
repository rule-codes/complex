import Complex
import Testing

#if canImport(Darwin)
    import Darwin
#elseif canImport(Glibc)
    import Glibc
#elseif canImport(ucrt)
    import ucrt
#endif

enum `Complex Native Math Tests` {}

extension `Complex Native Math Tests` {
    @Suite struct `Native complex operations preserve numerical boundaries` {
        @Test func `Scaled norms agree with a platform oracle across binary exponents`() {
            var state: UInt64 = 0x3141_5926_5358_9793
            func next() -> Double {
                state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
                return Double(bitPattern: state & 0x7FEF_FFFF_FFFF_FFFF)
            }
            for _ in 0..<6000 {
                let x = next()
                let y = next()
                let actual = Complex.Number(x, y).magnitude().value
                #if canImport(Darwin)
                    let expected = Darwin.hypot(x, y)
                #elseif canImport(Glibc)
                    let expected = Glibc.hypot(x, y)
                #elseif canImport(ucrt)
                    let expected = ucrt.hypot(x, y)
                #endif
                #expect(
                    actual == expected || abs(actual - expected) <= 2 * max(actual.ulp, expected.ulp)
                )
            }
        }

        @Test func `Norms preserve subnormals and infinity dominates NaN`() {
            let tiny = Double.leastNonzeroMagnitude
            #expect(Complex.Number(tiny, 0.0).magnitude().value == tiny)
            #expect(Complex.Number(-0.0, -0.0).magnitude().value.sign == .plus)
            #expect(Complex.Number(Double.infinity, Double.nan).magnitude().value == .infinity)
            #expect(Complex.Number(Double.nan, Double.infinity).magnitude().value == .infinity)
            #expect(Complex.Number(Double.nan, 0.0).magnitude().value.isNaN)
            let large = Double.greatestFiniteMagnitude / 2
            #expect(Complex.Number(large, large).magnitude().value.isFinite)
        }

        @Test func `Square roots retain signed branch cut sides and handle infinite components`() {
            let upper = Complex.Number(-4.0, 0.0).math.sqrt()
            let lower = Complex.Number(-4.0, -0.0).math.sqrt()
            #expect(upper.real.value == 0 && upper.imaginary.value == 2)
            #expect(lower.real.value == 0 && lower.imaginary.value == -2)
            #expect(Complex.Number(-0.0, -0.0).math.sqrt().imaginary.value.sign == .minus)
            let positive = Complex.Number(Double.infinity, -0.0).math.sqrt()
            #expect(positive.real.value == .infinity && positive.imaginary.value.sign == .minus)
            let negative = Complex.Number(-Double.infinity, -0.0).math.sqrt()
            #expect(negative.real.value == 0 && negative.imaginary.value == -.infinity)
            let imaginary = Complex.Number(Double.nan, -Double.infinity).math.sqrt()
            #expect(imaginary.real.value == .infinity && imaginary.imaginary.value == -.infinity)
        }

        @Test func `Square roots remain finite at both ends of the scalar range`() {
            for value in [
                Double.leastNonzeroMagnitude, .leastNormalMagnitude, 1, .greatestFiniteMagnitude,
            ] {
                let root = Complex.Number(value, value).math.sqrt()
                #expect(root.isFinite && root.real.value > 0 && root.imaginary.value > 0)
                let ratio = root.imaginary.value / root.real.value
                #expect(abs(ratio - (Double(2).squareRoot() - 1)) < 1e-15)
            }
        }

        @Test func `Half precision arithmetic needs no elementary function conformance`() {
            let value = Complex.Number<Float16>(3, 4)
            #expect(value.magnitude().value == 5)
            #expect(value.math.sqrt() == Complex.Number<Float16>(2, 1))
            #expect(Complex.Number<Float16>(2, 3).math.pow(3) == Complex.Number<Float16>(-46, 9))
            #expect(Complex.Number<Float16>.i.math.pow(Int.min) == .one)
            #expect(Complex.Number<Float16>.zero.math.pow(0) == .one)
            #expect(Complex.Number<Float16>.zero.math.pow(-1).real.value == .infinity)
        }

        @Test func `Euclidean tolerance rejects overflow driven false matches`() {
            let huge = Double.greatestFiniteMagnitude
            let value = Complex.Number(huge, huge)
            #expect(!value.equals.approximate(-value, absolute: 0, relative: 0.5))
            #expect(value.equals.approximate(-value, absolute: 0, relative: 2))
            #expect(!value.equals.approximate(value, tolerance: -1))
            #expect(!value.equals.approximate(value, tolerance: Complex.Real(Double.nan)))
            #expect(
                !Complex.Number(huge, 1e-100).equals.approximate(
                    Complex.Number(huge, 0.0),
                    tolerance: 1e-101
                )
            )
            #expect(
                Complex.Number(Double.infinity, 0.0).equals.approximate(
                    Complex.Number(Double.infinity, 0.0),
                    tolerance: 0
                )
            )
        }

        @Test func `Zero root degrees are invalid and negative roots use reciprocals`() {
            let invalid = Complex.Number<Double>.zero.math.root(0)
            #expect(invalid.real.value.isNaN && invalid.imaginary.value.isNaN)
            #expect(Complex.Number<Double>.zero.math.root(-3).real.value == .infinity)
            #expect(Complex.Number(2.0, 0.0).math.root(-1) == Complex.Number(0.5, 0.0))
        }

        @Test func `Square roots of undefined components stay undefined where no limit exists`() {
            let positive = Complex.Number(Double.infinity, Double.nan).math.sqrt()
            #expect(positive.real.value == .infinity && positive.imaginary.value.isNaN)
            let negative = Complex.Number(-Double.infinity, Double.nan).math.sqrt()
            #expect(negative.real.value.isNaN && negative.imaginary.value.magnitude == .infinity)
            for value in [Complex.Number(Double.nan, 1.0), Complex.Number(1.0, Double.nan)] {
                let root = value.math.sqrt()
                #expect(root.real.value.isNaN && root.imaginary.value.isNaN)
            }
        }

        @Test func `The first root is the value itself and a root of zero is zero`() {
            let value = Complex.Number(-2.0, 3.0)
            #expect(value.math.root(1) == value)
            #expect(Complex.Number<Double>.zero.math.root(3) == .zero)
            #expect(Complex.Number<Double>.zero.math.pow(3) == .zero)
        }

        @Test func `Lengths and square roots equal those scaled by the exponent at every magnitude`() {
            var state: UInt32 = 0x2718_2818
            func next() -> Float {
                state = state &* 1_664_525 &+ 1_013_904_223
                return Float(bitPattern: state & 0x7F7F_FFFF)
            }
            let edges: [Float] = [
                0, .leastNonzeroMagnitude, .leastNormalMagnitude, 1, .greatestFiniteMagnitude.nextDown,
                .greatestFiniteMagnitude,
            ]
            let pairs =
                edges.flatMap { x in edges.map { (x, $0) } } + (0..<2000).map { _ in (next(), next()) }
            for (x, y) in pairs where max(x, y) > 0 {
                let length = Self.length(x, y)
                #expect(Complex.Number(x, y).magnitude().value == length)

                let exponent = max(x, y).exponent
                let even = exponent - (exponent & 1)
                let a = Float(sign: .plus, exponent: -even, significand: x)
                let b = Float(sign: .plus, exponent: -even, significand: y)
                let root = ((Self.length(a, b) + a) / 2).squareRoot()
                let real = Float(sign: .plus, exponent: even / 2, significand: root)
                #expect(Complex.Number(x, y).math.sqrt() == Complex.Number(real, y / (2 * real)))
            }
        }

        private static func length(_ x: Float, _ y: Float) -> Float {
            let exponent = max(x, y).exponent
            let a = Float(sign: .plus, exponent: -exponent, significand: x)
            let b = Float(sign: .plus, exponent: -exponent, significand: y)
            let root = (a * a).addingProduct(b, b).squareRoot()
            return Float(sign: .plus, exponent: exponent, significand: root)
        }
    }
}
