extension Complex.Number where Scalar: BinaryFloatingPoint {

    public var description: String {
        if real._value.isInfinite || imaginary._value.isInfinite { return "inf" }
        if real._value.isNaN || imaginary._value.isNaN { return "nan" }
        return "(\(real._value), \(imaginary._value))"
    }
}
