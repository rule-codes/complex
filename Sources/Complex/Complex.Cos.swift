extension Complex {

    /// The cosine of a complex number: `z.math.cos()`.
    public struct Cos<Scalar>: Sendable where Scalar: Sendable {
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
    public var cos: Complex.Cos<Scalar> {
        Complex.Cos(complex)
    }
}

extension Complex.Cos
where Scalar: BinaryFloatingPoint & Trigonometry.`Protocol` & Exponential.`Protocol` {

    @inlinable
    public func callAsFunction() -> Complex.Number<Scalar> {

        let iz = Complex.Number(-complex.imaginary._value, complex.real._value)
        return iz.math.cosh()
    }
}
