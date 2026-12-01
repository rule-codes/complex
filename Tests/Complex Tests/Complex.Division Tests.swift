import Testing

@testable import Complex

enum `Complex.Division Tests` {}

extension `Complex.Division Tests` {
    @Suite
    struct `Complex division preserves quotients across scale and boundary values` {

        let tolerance: Complex.Real<Double> = 1e-10

        @Test
        func `Multiplying a complex quotient by its divisor recovers the numerator`() {
            let z = Complex.Number(3.0, 4.0)
            let w = Complex.Number(1.0, 2.0)
            let result = z / w

            let product = result * w
            #expect(product.equals.approximate(z, tolerance: tolerance))
        }

        @Test
        func `Complex division by one preserves the numerator`() {
            let z = Complex.Number(3.0, 4.0)
            let result = z / Complex.Number<Double>.one
            #expect(result.equals.approximate(z, tolerance: tolerance))
        }

        @Test
        func `Division by the imaginary unit rotates the Cartesian components`() {

            let z = Complex.Number(3.0, 4.0)
            let result = z / Complex.Number<Double>.i

            let expected = Complex.Number(4.0, -3.0)
            #expect(result.equals.approximate(expected, tolerance: tolerance))
        }

        @Test
        func `Complex division by zero is infinity for a nonzero numerator and NaN otherwise`() {
            let zero = Complex.Number<Double>.zero

            let finiteOverZero = Complex.Number(1.0, 2.0) / zero
            #expect(finiteOverZero.real._value == .infinity)
            #expect(finiteOverZero.imaginary._value == 0)

            let infiniteOverZero = Complex.Number(-Double.infinity, Double.nan) / zero
            #expect(infiniteOverZero.real._value == .infinity)
            #expect(infiniteOverZero.imaginary._value == 0)

            let zeroOverZero = zero / zero
            #expect(zeroOverZero.real._value.isNaN)
            #expect(zeroOverZero.imaginary._value.isNaN)

            let nanOverZero = Complex.Number(Double.nan, 1.0) / zero
            #expect(nanOverZero.real._value.isNaN)
            #expect(nanOverZero.imaginary._value.isNaN)
        }

        @Test
        func `Zero divided by a nonzero complex value remains zero`() {
            let result = Complex.Number<Double>.zero / Complex.Number(1.0, 2.0)
            #expect(result.equals.approximate(Complex.Number<Double>.zero, tolerance: tolerance))
        }

        @Test
        func `Equal large complex values divide to one`() {

            let large = Double.greatestFiniteMagnitude / 4
            let z = Complex.Number(large, large)
            let w = Complex.Number(large, large)
            let result = z / w

            #expect(result.equals.approximate(Complex.Number<Double>.one, tolerance: 1e-5))
        }

        @Test
        func `Complex division by a small denominator retains a finite quotient`() {

            let small = Double.leastNormalMagnitude * 4
            let z = Complex.Number(1.0, 1.0)
            let w = Complex.Number(small, small)
            let result = z / w

            #expect(result.isFinite)
            #expect(result.magnitude() > 1.0)
        }

        @Test
        func `Scaling both complex operands preserves their quotient`() {

            let z = Complex.Number(3.0, 4.0)
            let w = Complex.Number(1.0, 2.0)
            let t: Complex.Real<Double> = Complex.Real(1e100)

            let result1 = z / w
            let result2 = z.scalar.multiply(by: t) / w.scalar.multiply(by: t)

            #expect(result1.equals.approximate(result2, tolerance: 1e-5))
        }

        @Test
        func `Complex division reverses multiplication by the divisor`() {
            let z = Complex.Number(3.0, 4.0)
            let w = Complex.Number(1.0, 2.0)

            let product = z * w
            let result = product / w
            #expect(result.equals.approximate(z, tolerance: tolerance))
        }

        @Test
        func `Complex reciprocals agree with division of one`() {
            let w = Complex.Number(1.0, 2.0)

            let recip1 = Complex.Number<Double>.one / w
            let recip2 = w.reciprocal
            #expect(recip1.equals.approximate(recip2, tolerance: tolerance))
        }

        @Test
        func `Complex reciprocals rescale where the squared length overflows or underflows`() {
            let large = Complex.Number(1e200, 1e200)
            let largeReciprocal = large.reciprocal
            #expect(!largeReciprocal.isZero)
            #expect(largeReciprocal.equals.approximate(Complex.Number<Double>.one / large, tolerance: 0))
            #expect(largeReciprocal.equals.approximate(Complex.Number(5e-201, -5e-201), tolerance: 1e-210))

            let small = Complex.Number(1e-200, 1e-200)
            let smallReciprocal = small.reciprocal
            #expect(smallReciprocal.isFinite)
            #expect(smallReciprocal.equals.approximate(Complex.Number(5e199, -5e199), tolerance: 1e190))
        }

        @Test
        func `Non-finite operands give zero only for a finite numerator over an infinite divisor`() {
            let tiny = Complex.Number(Double.leastNonzeroMagnitude, 0.0)
            let infinite = Complex.Number(Double.infinity, 0.0)

            let overTiny = infinite / tiny
            #expect(!overTiny.isFinite)
            #expect(overTiny.real._value == .infinity)

            let infOverInf = infinite / infinite
            #expect(infOverInf.real._value.isNaN)
            #expect(infOverInf.imaginary._value.isNaN)

            let finiteOverInf = Complex.Number(1.0, 2.0) / infinite
            #expect(finiteOverInf.isZero)
        }
    }
}
