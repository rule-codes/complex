extension Complex.Number.Math.Exp {

    /// `exp(z) - 1`, accurate near zero: `z.math.exp.minus.one()`.
    public struct Minus: Sendable {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Math.Exp {

    @inlinable
    public var minus: Minus {
        Minus(complex)
    }
}

extension Complex.Number.Math.Exp.Minus
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {
    @inlinable
    public func one() -> Complex.Number<Scalar> {
        let x = complex.real._value
        let y = complex.imaginary._value
        if y == 0 { return Complex.Number(Scalar.expm1(x), y) }
        if !complex.isFinite || x >= Scalar.log(Scalar.greatestFiniteMagnitude) - 1 {
            let value = complex.math.exp()
            return Complex.Number(value.real._value - 1, value.imaginary._value)
        }
        let sinHalfY = Scalar.sin(y / 2)
        let cosm1 = -2 * sinHalfY * sinHalfY
        let real = Scalar.expm1(x) * Scalar.cos(y) + cosm1
        let imaginary = Scalar.exp(x) * Scalar.sin(y)
        return Complex.Number(real, imaginary)
    }
}
