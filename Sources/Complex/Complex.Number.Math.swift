extension Complex.Number {

    public struct Math {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Math: Swift::Sendable where Scalar: Swift::Sendable {
}

extension Complex.Number {

    @inlinable
    public var math: Math {
        Math(self)
    }
}

extension Complex.Number.Math: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Math: Swift.Hashable where Scalar: Swift.Hashable {}
