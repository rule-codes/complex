extension Complex.Number {

    public struct Polar {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number.Polar: Swift::Sendable where Scalar: Swift::Sendable {}

extension Complex.Number {

    @inlinable
    public var polar: Polar { Polar(self) }
}
