extension Complex.Number.Equals {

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
        let allowance: Tolerance<Scalar>
        do throws(Tolerance<Scalar>.Error) {
            allowance = try Tolerance<Scalar>(absolute: tolerance._value)
        } catch {
            return false
        }
        return allowance.contains(complex.real._value, other.real._value)
            && allowance.contains(complex.imaginary._value, other.imaginary._value)
    }
}
