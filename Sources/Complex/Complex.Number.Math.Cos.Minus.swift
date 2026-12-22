extension Complex.Number.Math.Cos {

    public struct Minus: Sendable {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Math.Cos {

    @inlinable
    public var minus: Minus {
        Minus(complex)
    }
}

extension Complex.Number.Math.Cos.Minus
where Scalar: BinaryFloatingPoint & Trigonometry.`Protocol` & Exponential.`Protocol` {

    @inlinable
    public func one() -> Complex.Number<Scalar> {
        let halfZ = complex.scalar.divide(by: Complex.Real(Scalar(2)))
        let sinHalf = halfZ.math.sin()
        return (sinHalf * sinHalf).scalar.multiply(by: Complex.Real(Scalar(-2)))
    }
}

extension Complex.Number.Math.Cos.Minus: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math.Cos.Minus: Swift.Hashable where Scalar: Swift.Hashable {}
