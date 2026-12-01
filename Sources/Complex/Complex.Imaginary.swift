extension Complex {

    public struct Imaginary<Scalar>: Sendable where Scalar: Sendable {
        @usableFromInline
        internal var _value: Scalar

        @inlinable
        public init(_ value: Scalar) {
            self._value = value
        }
    }
}

extension Complex.Imaginary {

    @inlinable
    public var value: Scalar {
        @inline(always) get { _value }
        @inline(always) set { _value = newValue }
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
    public var isFinite: Bool { _value.isFinite }

    @inlinable
    public var isZero: Bool { _value == 0 }

    @inlinable
    public var isNormal: Bool { _value.isNormal }

    @inlinable
    public var isSubnormal: Bool { _value.isSubnormal }

    @inlinable
    public var isNaN: Bool { _value.isNaN }

    @inlinable
    public var isInfinite: Bool { _value.isInfinite }

    @inlinable
    public var sign: FloatingPointSign { _value.sign }

    @inlinable
    public var abs: Complex.Real<Scalar> { Complex.Real(Swift::abs(_value)) }
}

#if !hasFeature(Embedded)
    extension Complex.Imaginary: Swift::CustomDebugStringConvertible
    where Scalar: Swift::CustomDebugStringConvertible {

        @inlinable
        public var debugDescription: String { "Imaginary(\(String(reflecting: _value)))" }
    }
#endif

extension Complex.Imaginary: Swift::CustomStringConvertible
where Scalar: Swift::CustomStringConvertible {

    @inlinable
    public var description: String { "\(_value.description)i" }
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
