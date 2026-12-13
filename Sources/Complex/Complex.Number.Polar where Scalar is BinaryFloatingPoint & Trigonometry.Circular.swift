public import Angle
public import Tagged

extension Complex.Number.Polar where Scalar: BinaryFloatingPoint & Trigonometry.Circular {
    @inlinable
    public static func phase(of z: Complex.Number<Scalar>) -> Angle.Radian.Value<Scalar> {
        Angle.Radian.Value(_unchecked: Scalar.atan2(z.imaginary._value, z.real._value))
    }

    @inlinable
    public var phase: Angle.Radian.Value<Scalar> {
        Self.phase(of: complex)
    }

}
