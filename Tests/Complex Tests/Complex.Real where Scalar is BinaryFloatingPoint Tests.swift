import Complex
import Testing

@Suite struct `Complex.Real where Scalar is BinaryFloatingPoint Tests` {
    let real: Complex.Real<Float> = 6
    let imaginary: Complex.Imaginary<Float> = 2

    @Test func `A real and an imaginary part add and subtract to the number with those parts`() {
        #expect(real + imaginary == Complex.Number(6, 2))
        #expect(imaginary + real == Complex.Number(6, 2))
        #expect(real - imaginary == Complex.Number(6, -2))
        #expect(imaginary - real == Complex.Number(-6, 2))
    }

    @Test func `A product or quotient of a real and an imaginary value is the same as of two numbers`() {
        let x = Complex.Number(real: real, imaginary: 0)
        let y = Complex.Number(real: 0, imaginary: imaginary)
        #expect(Complex.Number(real: 0, imaginary: real * imaginary) == x * y)
        #expect(Complex.Number(real: 0, imaginary: imaginary * real) == y * x)
        #expect(Complex.Number(real: 0, imaginary: real / imaginary) == x / y)
        #expect(Complex.Number(real: 0, imaginary: imaginary / Complex.Real(4)) == y / Complex.Number(4, 0))
    }

    @Test func `A scalar gives its real and its imaginary value`() {
        let scalar: Float = 2
        #expect(scalar.real + scalar.i == Complex.Number(2, 2))
    }
}
