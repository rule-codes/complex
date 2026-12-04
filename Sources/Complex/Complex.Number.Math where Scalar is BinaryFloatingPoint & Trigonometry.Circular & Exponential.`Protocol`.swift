extension Complex.Number.Math
where Scalar: BinaryFloatingPoint & Trigonometry.Circular & Exponential.`Protocol` {

    @inlinable
    public func root<Degree: BinaryInteger>(_ n: Degree) -> Complex.Number<Scalar> {
        if n == 0 { return Complex.Number(.nan, .nan) }
        if n == 1 { return complex }
        if n == 2 { return sqrt() }
        if n == -1 { return Complex.Number<Scalar>.one / complex }
        if complex.isZero { return n < 0 ? .infinity : .zero }
        return complex.math.log().scalar.divide(by: Complex.Real(Scalar(n))).math.exp()
    }
}
