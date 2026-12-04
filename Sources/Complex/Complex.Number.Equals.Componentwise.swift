extension Complex.Number.Equals {

    /// Approximate equality that checks each component on its own.
    public struct Componentwise: Sendable {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Equals {

    @inlinable
    public var componentwise: Componentwise {
        Componentwise(complex)
    }
}

extension Complex.Number.Equals.Componentwise where Scalar: BinaryFloatingPoint {

    @inlinable
    public func approximate(
        _ other: Complex.Number<Scalar>,
        tolerance: Complex.Real<Scalar>
    ) -> Bool {
        guard let allowance = try? Tolerance<Scalar>(absolute: tolerance._value) else {
            return false
        }
        return allowance.contains(complex.real._value, other.real._value)
            && allowance.contains(complex.imaginary._value, other.imaginary._value)
    }
}
