extension Complex {

    /// The exponential of a complex number: `z.math.exp()`.
    public struct Exp<Scalar>: Sendable where Scalar: Sendable {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Math {

    @inlinable
    public var exp: Complex.Exp<Scalar> {
        Complex.Exp(complex)
    }
}

extension Complex.Exp
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {
    @inlinable
    public func callAsFunction() -> Complex.Number<Scalar> {
        let x = complex.real._value
        let y = complex.imaginary._value
        if y == 0 { return Complex.Number(Scalar.exp(x), y) }
        if !y.isFinite {
            if x == -.infinity { return .zero }
            if x == .infinity { return Complex.Number(.infinity, .nan) }
            return Complex.Number(.nan, .nan)
        }
        if x.isNaN { return Complex.Number(.nan, .nan) }
        return Complex.Number(
            Complex.Number<Scalar>._exponentialComponent(Scalar.cos(y), exponent: x),
            Complex.Number<Scalar>._exponentialComponent(Scalar.sin(y), exponent: x)
        )
    }
}
