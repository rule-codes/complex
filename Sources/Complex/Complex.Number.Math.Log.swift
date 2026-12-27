extension Complex.Number.Math {

    public struct Log: Sendable {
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
    public var log: Log {
        Log(complex)
    }
}

extension Complex.Number.Math.Log
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {

    @inlinable
    public func callAsFunction() -> Complex.Number<Scalar> {
        let z = complex

        let x = z.real.value
        let y = z.imaginary.value

        let phase = Scalar.atan2(y, x)
        if x.isInfinite || y.isInfinite { return Complex.Number(.infinity, phase) }
        if x.isNaN || y.isNaN { return Complex.Number(.nan, .nan) }
        if z.isZero { return Complex.Number(-.infinity, phase) }

        let u = max(x.magnitude, y.magnitude)
        let v = min(x.magnitude, y.magnitude)

        let r = v / u
        if u >= 1 || u >= u * u + v * v {
            return Complex.Number(
                Scalar.log(u) + Scalar.log1p(r * r) / 2,
                phase
            )
        }

        let (a, b) = Multiplication.augmented(u, u)
        let (c, d) = Multiplication.augmented(v, v)
        var (s, e) = Addition.augmented(large: Scalar(-1), small: a)
        s = (s + c) + e + b + d

        return Complex.Number(
            Scalar.log1p(s) / 2,
            phase
        )
    }
}

extension Complex.Number.Math.Log: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Log: Swift.Hashable where Scalar: Swift.Hashable {}
