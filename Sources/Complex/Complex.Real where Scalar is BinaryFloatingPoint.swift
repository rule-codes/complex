extension Complex.Real where Scalar: BinaryFloatingPoint {

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(lhs.value + rhs.value)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        Self(lhs.value - rhs.value)
    }

    @inlinable
    public static func * (lhs: Self, rhs: Self) -> Self {
        Self(lhs.value * rhs.value)
    }

    @inlinable
    public static func / (lhs: Self, rhs: Self) -> Self {
        Self(lhs.value / rhs.value)
    }

    @inlinable
    public static prefix func - (x: Self) -> Self {
        Self(-x.value)
    }

    @inlinable
    public static func += (lhs: inout Self, rhs: Self) {
        lhs.value += rhs.value
    }

    @inlinable
    public static func -= (lhs: inout Self, rhs: Self) {
        lhs.value -= rhs.value
    }

    @inlinable
    public static func *= (lhs: inout Self, rhs: Self) {
        lhs.value *= rhs.value
    }

    @inlinable
    public static func /= (lhs: inout Self, rhs: Self) {
        lhs.value /= rhs.value
    }

    @inlinable
    public static func + (lhs: Self, rhs: Complex.Imaginary<Scalar>) -> Complex.Number<Scalar> {
        Complex.Number(real: lhs, imaginary: rhs)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Complex.Imaginary<Scalar>) -> Complex.Number<Scalar> {
        Complex.Number(real: lhs, imaginary: -rhs)
    }

    @inlinable
    public static func * (lhs: Self, rhs: Complex.Imaginary<Scalar>) -> Complex.Imaginary<Scalar> {
        Complex.Imaginary(lhs.value * rhs.value)
    }

    @inlinable
    public static func / (lhs: Self, rhs: Complex.Imaginary<Scalar>) -> Complex.Imaginary<Scalar> {
        Complex.Imaginary(-lhs.value / rhs.value)
    }
}
