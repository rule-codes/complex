extension Complex {

    public struct Imaginary<Scalar>: Sendable where Scalar: Sendable {
        public var value: Scalar

        @inlinable
        public init(_ value: Scalar) {
            self.value = value
        }
    }
}

extension Complex.Imaginary: Swift::Equatable where Scalar: Swift::Equatable {}

extension Complex.Imaginary: Swift::Hashable where Scalar: Swift::Hashable {}

extension Complex.Imaginary where Scalar: BinaryFloatingPoint {

    @inlinable
    public static var i: Self { Self(1) }

    @inlinable
    public static var zero: Self { Self(0) }
}

extension Complex.Imaginary where Scalar: BinaryFloatingPoint {

    @inlinable
    public var isFinite: Bool { value.isFinite }

    @inlinable
    public var isZero: Bool { value == 0 }

    @inlinable
    public var isNormal: Bool { value.isNormal }

    @inlinable
    public var abs: Complex.Real<Scalar> { Complex.Real(Swift::abs(value)) }
}

#if !hasFeature(Embedded)
    extension Complex.Imaginary: Swift::CustomDebugStringConvertible
    where Scalar: Swift::CustomDebugStringConvertible {

        @inlinable
        public var debugDescription: String { "Imaginary(\(String(reflecting: value)))" }
    }
#endif

extension Complex.Imaginary: Swift::CustomStringConvertible
where Scalar: Swift::CustomStringConvertible {

    @inlinable
    public var description: String { "\(value.description)i" }
}

extension Complex.Imaginary: Swift::ExpressibleByFloatLiteral
where Scalar: Swift::ExpressibleByFloatLiteral {

    @inlinable
    public init(floatLiteral value: Scalar.FloatLiteralType) {
        self.init(Scalar(floatLiteral: value))
    }
}

extension Complex.Imaginary: Swift::ExpressibleByIntegerLiteral
where Scalar: Swift::ExpressibleByIntegerLiteral {

    @inlinable
    public init(integerLiteral value: Scalar.IntegerLiteralType) {
        self.init(Scalar(integerLiteral: value))
    }
}
