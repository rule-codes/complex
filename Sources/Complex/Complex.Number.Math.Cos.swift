extension Complex.Number.Math {

    public struct Cos: Sendable {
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
    public var cos: Cos {
        Cos(complex)
    }
}

extension Complex.Number.Math.Cos
where Scalar: BinaryFloatingPoint & Trigonometry.`Protocol` & Exponential.`Protocol` {

    @inlinable
    public func callAsFunction() -> Complex.Number<Scalar> {

        let iz = Complex.Number(-complex.imaginary.value, complex.real.value)
        return iz.math.cosh()
    }
}

extension Complex.Number.Math.Cos: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Cos: Swift.Hashable where Scalar: Swift.Hashable {}
