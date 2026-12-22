public import Tagged

extension Complex.Number.Polar where Scalar: BinaryFloatingPoint {

    @inlinable
    public static func length(of z: Complex.Number<Scalar>) -> Complex.Number<Scalar>.Modulus.Value {
        Complex.Number.Modulus.Value(
            _unchecked: Complex.Number<Scalar>._hypot(z.real.value, z.imaginary.value)
        )
    }

    @inlinable
    public var length: Complex.Number<Scalar>.Modulus.Value {
        Self.length(of: complex)
    }

    @inlinable
    public static func squared(of z: Complex.Number<Scalar>) -> Scalar {
        z.real.value * z.real.value + z.imaginary.value * z.imaginary.value
    }

    @inlinable
    public var squared: Scalar {
        Self.squared(of: complex)
    }
}
