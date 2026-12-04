extension Complex {

    /// A complex number to a power: `z.math.pow(w)`, `z.math.pow(n)`.
    public struct Pow<Scalar>: Sendable where Scalar: Sendable {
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
    public var pow: Complex.Pow<Scalar> {
        Complex.Pow(complex)
    }
}

extension Complex.Pow
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {
    @inlinable
    public func callAsFunction(_ w: Complex.Number<Scalar>) -> Complex.Number<Scalar> {
        let z = complex
        if w.isZero { return .one }
        if z.isZero { return w.real._value > 0 ? .zero : .infinity }
        return (w * z.math.log()).math.exp()
    }
}

extension Complex.Pow where Scalar: BinaryFloatingPoint {

    @inlinable
    public func callAsFunction<Exponent: BinaryInteger>(_ n: Exponent) -> Complex.Number<Scalar> {
        if n == 0 { return .one }
        if complex.isZero { return n < 0 ? .infinity : .zero }
        var exponent = n.magnitude
        var factor = n < 0 ? Complex.Number<Scalar>.one / complex : complex
        var result = Complex.Number<Scalar>.one
        while exponent != 0 {
            if exponent & 1 != 0 { result *= factor }
            exponent >>= 1
            if exponent != 0 { factor *= factor }
        }
        return result
    }
}
