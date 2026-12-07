extension Complex {

    public struct Number<Scalar>: Sendable where Scalar: Sendable {

        public var real: Real<Scalar>

        public var imaginary: Imaginary<Scalar>

        @inlinable
        public init(real: Real<Scalar>, imaginary: Imaginary<Scalar>) {
            self.real = real
            self.imaginary = imaginary
        }
    }
}

extension Complex.Number {

    @available(*, deprecated, renamed: "real.value")
    @inlinable
    public var realValue: Scalar { real.value }

    @available(*, deprecated, renamed: "imaginary.value")
    @inlinable
    public var imaginaryValue: Scalar { imaginary.value }
}

extension Complex.Number where Scalar: BinaryFloatingPoint {

    @inlinable
    public static var zero: Self { Self(.zero, .zero) }

    @inlinable
    public static var one: Self { Self(1, .zero) }

    @inlinable
    public static var i: Self { Self(.zero, 1) }

    @inlinable
    public init(_ real: Scalar) {
        self.init(real, .zero)
    }
}

extension Complex.Number {
    @inlinable
    public init(_ real: Scalar, _ imaginary: Scalar) {
        self.init(real: Complex.Real(real), imaginary: Complex.Imaginary(imaginary))
    }
}

#if !hasFeature(Embedded)
    extension Complex.Number: Swift::CustomDebugStringConvertible {

        public var debugDescription: String {
            "Complex.Number<\(Scalar.self)>(\(String(reflecting: real._value)), \(String(reflecting: imaginary._value)))"
        }
    }
#endif

#if !hasFeature(Embedded)
    extension Complex.Number: Swift::Decodable where Scalar: Swift::Decodable {

        public init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            let real = try container.decode(Scalar.self)
            let imaginary = try container.decode(Scalar.self)
            self.init(real, imaginary)
        }
    }
#endif

#if !hasFeature(Embedded)
    extension Complex.Number: Swift::Encodable where Scalar: Swift::Encodable {

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.unkeyedContainer()
            try container.encode(real.value)
            try container.encode(imaginary.value)
        }
    }
#endif

extension Complex.Number: Swift::Equatable where Scalar: Swift::Equatable {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.real == rhs.real && lhs.imaginary == rhs.imaginary
    }
}

extension Complex.Number: Swift::ExpressibleByFloatLiteral
where Scalar: Swift::ExpressibleByFloatLiteral & BinaryFloatingPoint {

    @inlinable
    public init(floatLiteral value: Scalar.FloatLiteralType) {
        self.init(Scalar(floatLiteral: value), .zero)
    }
}

extension Complex.Number: Swift::ExpressibleByIntegerLiteral
where Scalar: Swift::ExpressibleByIntegerLiteral & BinaryFloatingPoint {

    @inlinable
    public init(integerLiteral value: Scalar.IntegerLiteralType) {
        self.init(Scalar(integerLiteral: value), .zero)
    }
}

extension Complex.Number: Swift::Hashable where Scalar: Swift::Hashable {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(real)
        hasher.combine(imaginary)
    }
}
