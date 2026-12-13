public import Angle
public import Tagged

extension Complex.Number where Scalar: BinaryFloatingPoint & Trigonometry.Circular {

    @inlinable
    public init(length: Complex.Number<Scalar>.Modulus.Value, phase: Angle.Radian.Value<Scalar>) {
        let r = length.underlying
        let theta = phase.underlying
        self.init(
            r * Scalar.cos(theta),
            r * Scalar.sin(theta)
        )
    }
}
