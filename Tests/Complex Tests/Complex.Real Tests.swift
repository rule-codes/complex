import Complex
import Testing

@Suite struct `Complex.Real Tests` {
    @Test func `A compound assignment gives what its operator gives`() {
        let x: Complex.Real<Double> = 6
        let y: Complex.Real<Double> = 4
        var z = x
        z += y
        #expect(z == x + y)
        z -= y
        #expect(z == x)
        z *= y
        #expect(z == x * y)
        z /= y
        #expect(z == x)
    }

    @Test func `One is the identity of multiplication and zero of addition`() {
        let x: Complex.Real<Double> = 6
        #expect(x * .one == x)
        #expect(x + .zero == x)
    }

    @Test func `A description is the scalar's, and a debug description also names the type`() {
        let x: Complex.Real<Double> = 1.5
        #expect(x.description == "1.5")
        #expect(x.debugDescription == "Real(1.5)")
    }

    @Test func `Relative closeness scales with the values and refuses a negative tolerance`() {
        let x: Complex.Real<Double> = 1000
        #expect(x.equals.approximate(1000.1, absolute: 0, relative: 1e-3))
        #expect(!x.equals.approximate(1000.1, absolute: 0, relative: 1e-5))
        #expect(!x.equals.approximate(x, tolerance: -1))
    }
}
