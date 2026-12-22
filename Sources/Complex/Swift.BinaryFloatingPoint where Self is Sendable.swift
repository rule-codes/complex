extension Swift::BinaryFloatingPoint where Self: Swift::Sendable {

    @inlinable
    public var real: Complex.Real<Self> { .init(self) }

    @inlinable
    public var i: Complex.Imaginary<Self> { .init(self) }
}
