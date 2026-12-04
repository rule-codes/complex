extension Complex.Number.Math where Scalar: BinaryFloatingPoint {

    @inlinable
    public func sqrt() -> Complex.Number<Scalar> {
        let x = complex.real._value
        let y = complex.imaginary._value
        if y.isInfinite { return Complex.Number(.infinity, y) }
        if x.isInfinite {
            if x.sign == .plus {
                return Complex.Number(.infinity, y.isNaN ? .nan : Scalar(signOf: y, magnitudeOf: 0))
            }
            return Complex.Number(y.isNaN ? .nan : 0, Scalar(signOf: y, magnitudeOf: .infinity))
        }
        if x.isNaN || y.isNaN { return Complex.Number(.nan, .nan) }
        if complex.isZero { return Complex.Number(0, y) }

        let scale = max(x.magnitude, y.magnitude)
        let exponent = scale.exponent
        let evenExponent = exponent - (exponent & 1)
        let a = Scalar(sign: .plus, exponent: -evenExponent, significand: x.magnitude)
        let b = Scalar(sign: .plus, exponent: -evenExponent, significand: y.magnitude)
        let norm = Complex.Number<Scalar>._hypot(a, b)
        let root = ((norm + a) / 2).squareRoot()
        let large = Scalar(sign: .plus, exponent: evenExponent / 2, significand: root)
        let small = y.magnitude / (2 * large)
        return x.sign == .minus
            ? Complex.Number(small, Scalar(signOf: y, magnitudeOf: large))
            : Complex.Number(large, Scalar(signOf: y, magnitudeOf: small))
    }
}
