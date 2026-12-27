extension Complex.Number.Math.Exp {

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
        let x = complex.real.value
        let y = complex.imaginary.value
        if y == 0 { return Complex.Number(Scalar.expm1(x), y) }
        if !complex.isFinite || x >= Scalar.log(Scalar.greatestFiniteMagnitude) - 1.0 {
            let value = complex.math.exp()
            return Complex.Number(value.real.value - 1.0, value.imaginary.value)
        }
        let sinHalfY = Scalar.sin(y / 2)
        let cosm1 = -2.0 * sinHalfY * sinHalfY
        let real = Scalar.expm1(x) * Scalar.cos(y) + cosm1
        let imaginary = Scalar.exp(x) * Scalar.sin(y)
        return Complex.Number(real, imaginary)
    }
}

extension Complex.Number.Math.Exp.Minus: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Exp.Minus: Swift.Hashable where Scalar: Swift.Hashable {}
