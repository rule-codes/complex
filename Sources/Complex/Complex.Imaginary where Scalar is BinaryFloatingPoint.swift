extension Complex.Imaginary where Scalar: BinaryFloatingPoint {

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(lhs.value + rhs.value)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        Self(lhs.value - rhs.value)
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
    public static func * (lhs: Self, rhs: Self) -> Complex.Real<Scalar> {
        Complex.Real(-lhs.value * rhs.value)
    }

    @inlinable
    public static func / (lhs: Self, rhs: Self) -> Complex.Real<Scalar> {
        Complex.Real(lhs.value / rhs.value)
    }

    @inlinable
    public static func + (lhs: Self, rhs: Complex.Real<Scalar>) -> Complex.Number<Scalar> {
        Complex.Number(real: rhs, imaginary: lhs)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Complex.Real<Scalar>) -> Complex.Number<Scalar> {
        Complex.Number(real: -rhs, imaginary: lhs)
    }

    @inlinable
    public static func * (lhs: Self, rhs: Complex.Real<Scalar>) -> Self {
        Self(lhs.value * rhs.value)
    }

    @inlinable
    public static func / (lhs: Self, rhs: Complex.Real<Scalar>) -> Self {
        Self(lhs.value / rhs.value)
    }
}
