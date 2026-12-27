extension Complex.Number.Math.Log {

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

        let x = z.real.value
        let y = z.imaginary.value

        let half: Scalar = 0.5
        guard x.exponentBitPattern < half.exponentBitPattern && y.magnitude < 1 else {
            return Complex.Number(1.0 + x, y).math.log()
        }

        let onePlusX = 1.0 + x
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

extension Complex.Number.Math.Log.One: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Log.One: Swift.Hashable where Scalar: Swift.Hashable {}
