import Complex
import Testing

enum `Complex Elementary Boundary Tests` {}

extension `Complex Elementary Boundary Tests` {
    @Suite struct `Complex elementary functions preserve branch and range information` {
        @Test func `Logarithms distinguish zero poles and signed branch cut sides`() {
            let zero = Complex.Number(0.0, -0.0).math.log()
            #expect(zero.real.value == -.infinity && zero.imaginary.value.sign == .minus)
            let lower = Complex.Number(-0.0, -0.0).math.log()
            #expect(lower.real.value == -.infinity && lower.imaginary.value == -.pi)
            let pole = Complex.Number(-1.0, -0.0).math.log.one.plus()
            #expect(pole.real.value == -.infinity && pole.imaginary.value.sign == .minus)
            let infinite = Complex.Number(-Double.infinity, -0.0).math.log()
            #expect(infinite.real.value == .infinity && infinite.imaginary.value == -.pi)
            #expect(Complex.Number(Double.nan, 0.0).math.log().real.value.isNaN)
        }

        @Test func `Exponential limits preserve the real axis and a finite small component`() {
            let negative = Complex.Number(-Double.infinity, -0.0).math.exp()
            #expect(negative.real.value == 0 && negative.imaginary.value.sign == .minus)
            let positive = Complex.Number(Double.infinity, -0.0).math.exp()
            #expect(positive.real.value == .infinity && positive.imaginary.value == 0)
            let mixed = Complex.Number(1450.0, Double.leastNonzeroMagnitude).math.exp()
            #expect(mixed.real.value == .infinity)
            #expect(mixed.imaginary.value.isFinite && mixed.imaginary.value > 0)
            #expect(Complex.Number(-Double.infinity, Double.nan).math.exp() == .zero)
        }

        @Test func `Large negative hyperbolic arguments retain their component signs`() {
            let positive = Complex.Number(40.0, 1.0)
            let negative = Complex.Number(-40.0, 1.0)
            #expect(negative.math.cosh().real.value == positive.math.cosh().real.value)
            #expect(negative.math.cosh().imaginary.value == -positive.math.cosh().imaginary.value)
            #expect(negative.math.sinh().real.value == -positive.math.sinh().real.value)
            #expect(negative.math.sinh().imaginary.value == positive.math.sinh().imaginary.value)
            #expect(Complex.Number(1000.0, 0.0).math.cosh().imaginary.value == 0)
            #expect(Complex.Number(-1000.0, 0.0).math.sinh().imaginary.value == 0)
            let tangent = positive.math.tanh()
            #expect(tangent.real.value == 1 && tangent.imaginary.value > 0)
            #expect(negative.math.tanh().imaginary.value == tangent.imaginary.value)
        }

        @Test func `The hyperbolic sine of an infinite imaginary part is undefined except on the axis`() {
            let axis = Complex.Number(-0.0, Double.infinity).math.sinh()
            #expect(axis.real.value == 0 && axis.real.value.sign == .minus && axis.imaginary.value.isNaN)
            let finite = Complex.Number(1.0, Double.infinity).math.sinh()
            #expect(finite.real.value.isNaN && finite.imaginary.value.isNaN)
        }

        @Test func `The logarithm of a number near the unit circle keeps its small real part`() {
            let value = Complex.Number(0.8, 0.6).math.log()
            #expect(value.real.value != 0 && value.real.value.magnitude < 1e-16)
            #expect(value.imaginary.equals.approximate(0.643_501_108_793_284_4, tolerance: 1e-15))
        }

        @Test func `The cosine less one keeps the small result that a subtraction loses`() {
            let small = Complex.Number(1e-10, 0.0)
            #expect(small.math.cos().real.value - 1 == 0)
            #expect(small.math.cos.minus.one().real.equals.approximate(-5e-21, absolute: 0, relative: 1e-15))
        }

        @Test func `Exponentials stay finite where only the real exponential overflows`() {
            let exponential = Complex.Number(709.5, 1.0).math.exp()
            let expected = Complex.Number(7.321_022_327_454_795e307, 1.140_181_672_514_911e308)
            #expect(exponential.equals.approximate(expected, absolute: 0, relative: 1e-12))
            let difference = Complex.Number(709.5, 1.0).math.exp.minus.one()
            #expect(difference.equals.approximate(expected, absolute: 0, relative: 1e-12))

            let steep = Complex.Number(711.0, 1.5).math.exp()
            #expect(steep.real.equals.approximate(4.295_606_674_713_004e307, absolute: 0, relative: 1e-12))
            #expect(steep.imaginary.value == .infinity)

            let cosine = Complex.Number(710.0, 1.0).math.cosh()
            let half = Complex.Number(6.035_162_617_272_641e307, 9.399_208_879_688_907e307)
            #expect(cosine.equals.approximate(half, absolute: 0, relative: 1e-12))
            let tiny = Complex.Number(1450.0, Double.leastNonzeroMagnitude).math.cosh()
            #expect(
                tiny.imaginary.equals.approximate(1.317_508_485_316_817e306, absolute: 0, relative: 1e-12)
            )
        }

        @Test func `The exponential less one keeps the small result that a subtraction loses`() {
            let small = Complex.Number(1e-10, 1e-10).math.exp.minus.one()
            #expect(small.real.equals.approximate(1e-10, absolute: 0, relative: 1e-14))
            #expect(small.imaginary.equals.approximate(1.000_000_000_1e-10, absolute: 0, relative: 1e-14))
        }

        @Test func `The logarithm of one plus a value is finite beside its pole`() {
            let offset = Double(sign: .plus, exponent: -30, significand: 1)
            let value = Complex.Number(offset - 1, 0.0).math.log.one.plus()
            #expect(value.real.equals.approximate(-20.794_415_416_798_36, absolute: 0, relative: 1e-14))
            #expect(value.imaginary.value == 0)
        }

        @Test func `Exponentials without a limit are undefined`() {
            let growing = Complex.Number(Double.infinity, Double.infinity).math.exp()
            #expect(growing.real.value == .infinity && growing.imaginary.value.isNaN)
            for value in [Complex.Number(1.0, Double.infinity), Complex.Number(Double.nan, 1.0)] {
                let exponential = value.math.exp()
                #expect(exponential.real.value.isNaN && exponential.imaginary.value.isNaN)
            }
        }

        @Test func `Hyperbolic functions of undefined values keep only the components that have a limit`() {
            let axis = Complex.Number(Double.nan, -0.0).math.cosh()
            #expect(axis.real.value.isNaN && axis.imaginary.value == 0)
            #expect(axis.imaginary.value.sign == .minus)
            let infinite = Complex.Number(-Double.infinity, Double.infinity).math.cosh()
            #expect(infinite.real.value == .infinity && infinite.imaginary.value.isNaN)
            let zero = Complex.Number(0.0, Double.infinity).math.cosh()
            #expect(zero.real.value.isNaN && zero.imaginary.value == 0)

            let finite = Complex.Number(1.0, Double.infinity)
            let undefined = Complex.Number(Double.nan, 1.0)
            let results = [
                finite.math.cosh(), undefined.math.cosh(), undefined.math.sinh(),
                finite.math.tanh(), undefined.math.tanh(),
            ]
            for result in results {
                #expect(result.real.value.isNaN && result.imaginary.value.isNaN)
            }
        }

        @Test func `The hyperbolic tangent tends to a signed one with a signed zero`() {
            let first = Complex.Number(Double.infinity, 1.0).math.tanh()
            #expect(first.real.value == 1 && first.imaginary.value == 0)
            #expect(first.imaginary.value.sign == .plus)
            let second = Complex.Number(-Double.infinity, 2.0).math.tanh()
            #expect(second.real.value == -1 && second.imaginary.value == 0)
            #expect(second.imaginary.value.sign == .minus)
            let unbounded = Complex.Number(Double.infinity, Double.infinity).math.tanh()
            #expect(unbounded.real.value == 1 && unbounded.imaginary.value == 0)
        }

        @Test func `The imaginary unit raised to itself is real`() {
            let power = Complex.Number<Double>.i.math.pow(.i)
            #expect(power.equals.approximate(0.207_879_576_350_761_9, tolerance: 1e-15))
        }
    }
}
