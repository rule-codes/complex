extension Complex.Number {

    public struct Magnitude {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Magnitude: Swift::Sendable where Scalar: Swift::Sendable {}

extension Complex.Number {

    @inlinable
    public var magnitude: Magnitude {
        Magnitude(self)
    }
}

extension Complex.Number.Magnitude where Scalar: BinaryFloatingPoint {

    @inlinable
    public func callAsFunction() -> Complex.Real<Scalar> {
        Complex.Real(Complex.Number<Scalar>._hypot(complex.real.value, complex.imaginary.value))
    }

    @inlinable
    public var squared: Complex.Real<Scalar> {
        Complex.Real(
            complex.real.value * complex.real.value + complex.imaginary.value
                * complex.imaginary.value
        )
    }
}

extension Complex.Number.Magnitude: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Magnitude: Swift.Hashable where Scalar: Swift.Hashable {}
