extension Complex {

    public struct Real<Scalar>: Sendable where Scalar: Sendable {
        public var value: Scalar

        @inlinable
        public init(_ value: Scalar) {
            self.value = value
        }
    }
}

extension Complex.Real: Swift::Equatable where Scalar: Swift::Equatable {}

extension Complex.Real: Swift::Hashable where Scalar: Swift::Hashable {}

extension Complex.Real where Scalar: BinaryFloatingPoint {

    @inlinable
    public static var zero: Self { Self(0) }

    @inlinable
    public static var one: Self { Self(1) }
}

extension Complex.Real where Scalar: BinaryFloatingPoint {

    @inlinable
    public var isFinite: Bool { value.isFinite }

    @inlinable
    public var isZero: Bool { value == 0 }

    @inlinable
    public var isNormal: Bool { value.isNormal }

    @inlinable
    public var abs: Self { Self(Swift::abs(value)) }
}

extension Complex.Real: Swift::Comparable where Scalar: Swift::Comparable {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.value < rhs.value
    }
}

#if !hasFeature(Embedded)
    extension Complex.Real: Swift::CustomDebugStringConvertible
    where Scalar: Swift::CustomDebugStringConvertible {

        @inlinable
        public var debugDescription: String { "Real(\(String(reflecting: value)))" }
    }
#endif

extension Complex.Real: Swift::CustomStringConvertible
where Scalar: Swift::CustomStringConvertible {

    @inlinable
    public var description: String { value.description }
}

extension Complex.Real: Swift::ExpressibleByFloatLiteral
where Scalar: Swift::ExpressibleByFloatLiteral {

    @inlinable
    public init(floatLiteral value: Scalar.FloatLiteralType) {
        self.init(Scalar(floatLiteral: value))
    }
}

extension Complex.Real: Swift::ExpressibleByIntegerLiteral
where Scalar: Swift::ExpressibleByIntegerLiteral {

    @inlinable
    public init(integerLiteral value: Scalar.IntegerLiteralType) {
        self.init(Scalar(integerLiteral: value))
    }
}
