extension Complex.Number.Math.Log {

    /// `log(1 + z)`, accurate near zero: `z.math.log.one.plus()`.
    public struct One: Sendable {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Math.Log {

    @inlinable
    public var one: One {
        One(complex)
    }
}

extension Complex.Number.Math.Log.One
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {

    @inlinable
    public func plus() -> Complex.Number<Scalar> {
        let z = complex

        let x = z.real._value
        let y = z.imaginary._value

        guard 2 * abs(x) < 1 && abs(y) < 1 else {
            return Complex.Number(1 + x, y).math.log()
        }

        let onePlusX = 1 + x
        let phase = Scalar.atan2(y, onePlusX)

        let xp2 = Addition.augmented(large: Scalar(2), small: x)
        let a = Multiplication.augmented(x, xp2.head)
        let y2 = Multiplication.augmented(y, y)
        let s = (a.head + y2.head + a.tail + y2.tail) + x * xp2.tail

        return Complex.Number(
            Scalar.log1p(s) / 2,
            phase
        )
    }
}
