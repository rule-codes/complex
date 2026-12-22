import Complex
import Foundation
import Testing

@Suite struct `Complex.Number Tests` {
    let z = Complex.Number(3.0, -4.0)

    @Test func `A scalar and a literal are the number with no imaginary part`() {
        let scalar = 5.0
        let literal: Complex.Number<Double> = 5
        #expect(Complex.Number(scalar) == Complex.Number(5.0, 0.0))
        #expect(literal == Complex.Number(scalar))
    }

    @Test func `A number codes as its real and its imaginary part, in that order`() throws {
        let data = try JSONEncoder().encode(z)
        #expect(String(decoding: data, as: UTF8.self) == "[3,-4]")
        #expect(try JSONDecoder().decode(Complex.Number<Double>.self, from: data) == z)
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Complex.Number<Double>.self, from: Data("[3]".utf8))
        }
    }

    @Test func `Equal numbers are one member of a set, whatever the sign of a zero`() {
        let set: Set = [Complex.Number(0.0, 0.0), Complex.Number(-0.0, -0.0), z]
        #expect(set == [.zero, z])
    }

    @Test func `A debug description names the scalar's type`() {
        #expect(z.debugDescription == "Complex.Number<Double>(3.0, -4.0)")
    }

    @Test func `A compound assignment gives what its operator gives`() {
        let w = Complex.Number(1.0, 2.0)
        var x = z
        x += w
        #expect(x == z + w)
        x -= w
        #expect(x == z)
        x *= w
        #expect(x == z * w)
        x /= w
        #expect(x == z)
    }

    @Test func `An operand on one axis gives what the number with that one part gives`() {
        let real: Complex.Real<Double> = 25
        let imaginary: Complex.Imaginary<Double> = 25
        let x = Complex.Number(25.0, 0.0)
        let y = Complex.Number(0.0, 25.0)
        #expect(z + imaginary == z + y)
        #expect(imaginary + z == y + z)
        #expect(z - real == z - x)
        #expect(real - z == x - z)
        #expect(z - imaginary == z - y)
        #expect(imaginary - z == y - z)
        #expect(real * z == x * z)
        #expect(z * imaginary == z * y)
        #expect(imaginary * z == y * z)
        #expect(real / z == Complex.Number(3.0, 4.0))
        #expect(imaginary / z == Complex.Number(-4.0, 3.0))
        #expect(z / Complex.Imaginary(2) == z / Complex.Number(0.0, 2.0))
    }

    @Test func `A finite number divided by an infinite one is zero, and by a NaN is NaN`() {
        #expect(z / Complex.Number(Double.infinity, 0.0) == .zero)
        #expect(z / Complex.Number(0.0, -Double.infinity) == .zero)
        let quotient = z / Complex.Number(Double.nan, 0.0)
        #expect(quotient.real.value.isNaN && quotient.imaginary.value.isNaN)
    }
}
