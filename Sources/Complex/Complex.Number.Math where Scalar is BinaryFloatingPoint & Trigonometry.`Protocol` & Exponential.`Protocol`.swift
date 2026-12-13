extension Complex.Number.Math
where Scalar: BinaryFloatingPoint & Trigonometry.`Protocol` & Exponential.`Protocol` {
    @inlinable
    public func cosh() -> Complex.Number<Scalar> {
        let x = complex.real._value
        let y = complex.imaginary._value
        let sign = Scalar(signOf: x, magnitudeOf: 1)
        if y == 0 { return Complex.Number(Scalar.cosh(x), x.isNaN ? y : sign * y) }
        if !y.isFinite {
            if x.isInfinite { return Complex.Number(.infinity, .nan) }
            if x == 0 { return Complex.Number(.nan, x) }
            return Complex.Number(.nan, .nan)
        }
        if x.isNaN { return Complex.Number(.nan, .nan) }
        if x.magnitude >= -Scalar.log(Scalar.ulpOfOne) {
            return Complex.Number(
                Complex.Number<Scalar>._exponentialComponent(
                    Scalar.cos(y),
                    exponent: x.magnitude,
                    halved: true
                ),
                Complex.Number<Scalar>._exponentialComponent(
                    sign * Scalar.sin(y),
                    exponent: x.magnitude,
                    halved: true
                )
            )
        }
        return Complex.Number(Scalar.cosh(x) * Scalar.cos(y), Scalar.sinh(x) * Scalar.sin(y))
    }

    @inlinable
    public func sinh() -> Complex.Number<Scalar> {
        let x = complex.real._value
        let y = complex.imaginary._value
        if y == 0 { return Complex.Number(Scalar.sinh(x), y) }
        if !y.isFinite {
            if x.isInfinite || x == 0 { return Complex.Number(x, .nan) }
            return Complex.Number(.nan, .nan)
        }
        if x.isNaN { return Complex.Number(.nan, .nan) }
        if x.magnitude >= -Scalar.log(Scalar.ulpOfOne) {
            let sign = Scalar(signOf: x, magnitudeOf: 1)
            return Complex.Number(
                Complex.Number<Scalar>._exponentialComponent(
                    sign * Scalar.cos(y),
                    exponent: x.magnitude,
                    halved: true
                ),
                Complex.Number<Scalar>._exponentialComponent(
                    Scalar.sin(y),
                    exponent: x.magnitude,
                    halved: true
                )
            )
        }
        return Complex.Number(Scalar.sinh(x) * Scalar.cos(y), Scalar.cosh(x) * Scalar.sin(y))
    }

    @inlinable
    public func tanh() -> Complex.Number<Scalar> {
        let x = complex.real._value
        let y = complex.imaginary._value
        if y == 0 { return Complex.Number(Scalar.tanh(x), y) }
        if x.isInfinite {
            let phase = y.isFinite ? Scalar.sin(y) * Scalar.cos(y) : 0
            return Complex.Number(
                Scalar(signOf: x, magnitudeOf: 1),
                Scalar(signOf: phase, magnitudeOf: 0)
            )
        }
        guard complex.isFinite else { return Complex.Number(.nan, .nan) }
        if x.magnitude >= -Scalar.log(Scalar.ulpOfOne) {
            let decay = Scalar.exp(-2 * x.magnitude)
            let sine = Scalar.sin(y)
            let cosine = Scalar.cos(y)
            let denominator = 1 + 2 * (cosine * cosine - sine * sine) * decay + decay * decay
            let real = Scalar(signOf: x, magnitudeOf: (1 - decay * decay) / denominator)
            return Complex.Number(real, 4 * sine * cosine * decay / denominator)
        }
        return complex.math.sinh() / complex.math.cosh()
    }
}

extension Complex.Number.Math
where Scalar: BinaryFloatingPoint & Trigonometry.`Protocol` & Exponential.`Protocol` {

    @inlinable
    public func sin() -> Complex.Number<Scalar> {

        let iz = Complex.Number(-complex.imaginary._value, complex.real._value)
        let w = iz.math.sinh()

        return Complex.Number(w.imaginary._value, -w.real._value)
    }

    @inlinable
    public func tan() -> Complex.Number<Scalar> {

        let iz = Complex.Number(-complex.imaginary._value, complex.real._value)
        let w = iz.math.tanh()

        return Complex.Number(w.imaginary._value, -w.real._value)
    }
}

extension Complex.Number.Math
where Scalar: BinaryFloatingPoint & Trigonometry.`Protocol` & Exponential.`Protocol` {

    @inlinable
    public func acos() -> Complex.Number<Scalar> {
        let z = complex
        let one = Complex.Number<Scalar>.one

        let sqrt1mz = (one - z).math.sqrt()
        let sqrt1pz = (one + z).math.sqrt()

        let realPart = 2 * Scalar.atan2(sqrt1mz.real._value, sqrt1pz.real._value)
        let imagPart = Scalar.asinh((sqrt1pz.conjugate * sqrt1mz).imaginary._value)

        return Complex.Number(realPart, imagPart)
    }

    @inlinable
    public func asin() -> Complex.Number<Scalar> {
        let z = complex
        let one = Complex.Number<Scalar>.one

        let sqrt1mz = (one - z).math.sqrt()
        let sqrt1pz = (one + z).math.sqrt()

        let realPart = Scalar.atan2(z.real._value, (sqrt1mz * sqrt1pz).real._value)
        let imagPart = Scalar.asinh((sqrt1mz.conjugate * sqrt1pz).imaginary._value)

        return Complex.Number(realPart, imagPart)
    }

    @inlinable
    public func atan() -> Complex.Number<Scalar> {

        let iz = Complex.Number(-complex.imaginary._value, complex.real._value)
        let w = iz.math.atanh()

        return Complex.Number(w.imaginary._value, -w.real._value)
    }

    @inlinable
    public func acosh() -> Complex.Number<Scalar> {
        let z = complex
        let one = Complex.Number<Scalar>.one

        let sqrtZm1 = (z - one).math.sqrt()
        let sqrtZp1 = (z + one).math.sqrt()

        let realPart = Scalar.asinh((sqrtZm1.conjugate * sqrtZp1).real._value)
        let imagPart = 2 * Scalar.atan2(sqrtZm1.imaginary._value, sqrtZp1.real._value)

        return Complex.Number(realPart, imagPart)
    }

    @inlinable
    public func asinh() -> Complex.Number<Scalar> {

        let iz = Complex.Number(-complex.imaginary._value, complex.real._value)
        let w = iz.math.asin()

        return Complex.Number(w.imaginary._value, -w.real._value)
    }

    @inlinable
    public func atanh() -> Complex.Number<Scalar> {
        let z = complex
        let logOnePlusZ = z.math.log.one.plus()
        let logOneMinusZ = (-z).math.log.one.plus()
        return (logOnePlusZ - logOneMinusZ).scalar.divide(by: Complex.Real(Scalar(2)))
    }
}
