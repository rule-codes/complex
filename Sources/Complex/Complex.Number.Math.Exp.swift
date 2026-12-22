extension Complex.Number.Math {

    public struct Exp: Sendable {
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
    public var exp: Exp {
        Exp(complex)
    }
}

extension Complex.Number.Math.Exp
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {
    @inlinable
    public func callAsFunction() -> Complex.Number<Scalar> {
        let x = complex.real.value
        let y = complex.imaginary.value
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

extension Complex.Number.Math.Exp: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Exp: Swift.Hashable where Scalar: Swift.Hashable {}
