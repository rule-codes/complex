extension Complex.Number.Math {

    public struct Pow: Sendable {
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
    public var pow: Pow {
        Pow(complex)
    }
}

extension Complex.Number.Math.Pow
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {
    @inlinable
    public func callAsFunction(_ w: Complex.Number<Scalar>) -> Complex.Number<Scalar> {
        let z = complex
        if w.isZero { return .one }
        if z.isZero { return w.real.value > 0 ? .zero : .infinity }
        return (w * z.math.log()).math.exp()
    }
}

extension Complex.Number.Math.Pow where Scalar: BinaryFloatingPoint {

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

extension Complex.Number.Math.Pow: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Pow: Swift.Hashable where Scalar: Swift.Hashable {}
