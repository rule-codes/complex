import Complex
import Testing

@Suite struct `Complex.Imaginary Tests` {
    @Test func `The square of the imaginary unit is minus one`() {
        let i = Complex.Imaginary<Double>.i
        #expect(i * i == -Complex.Real.one)
    }

    @Test func `A product of two imaginary values divided by one of them, turned back, is the other`() {
        let x: Complex.Imaginary<Double> = 6
        let y: Complex.Imaginary<Double> = 4
        #expect(x * y == -24)
        #expect(x / y == 1.5)
        #expect((x / y) * y == x)
    }

    @Test func `A compound assignment gives what its operator gives`() {
        let x: Complex.Imaginary<Double> = 6
        let y: Complex.Imaginary<Double> = 4
        var z = x
        z += y
        #expect(z == x + y)
        z -= y
        #expect(z == x)
        #expect(x + .zero == x)
    }

    @Test func `A description ends in i, and a debug description names the type`() {
        let x: Complex.Imaginary<Double> = 2.5
        #expect(x.description == "2.5i")
        #expect(x.debugDescription == "Imaginary(2.5)")
    }

    @Test func `Relative closeness scales with the values and refuses a negative tolerance`() {
        let x: Complex.Imaginary<Double> = 1000
        #expect(x.equals.approximate(1000.1, absolute: 0, relative: 1e-3))
        #expect(!x.equals.approximate(1000.1, absolute: 0, relative: 1e-5))
        #expect(!x.equals.approximate(x, tolerance: -1))
    }
}
