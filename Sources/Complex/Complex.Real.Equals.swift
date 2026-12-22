public import Tolerance

extension Complex.Real {

    public struct Equals {
        @usableFromInline
        let real: Complex.Real<Scalar>

        @usableFromInline
        internal init(_ real: Complex.Real<Scalar>) {
            self.real = real
        }
    }
}

extension Complex.Real.Equals: Swift::Sendable where Scalar: Swift::Sendable {}

extension Complex.Real {

    @inlinable
    public var equals: Equals {
        Equals(self)
    }
}

extension Complex.Real.Equals where Scalar: BinaryFloatingPoint {

    @inlinable
    public func approximate(_ other: Complex.Real<Scalar>, tolerance: Complex.Real<Scalar>) -> Bool {
        approximate(other, absolute: tolerance)
    }

    @inlinable
    public func approximate(
        _ other: Complex.Real<Scalar>,
        absolute: Complex.Real<Scalar>,
        relative: Complex.Real<Scalar> = .zero
    ) -> Bool {
        do throws(Tolerance<Scalar>.Error) {
            return try Tolerance<Scalar>(absolute: absolute.value, relative: relative.value)
                .contains(real.value, other.value)
        } catch {
            return false
        }
    }
}

extension Complex.Real.Equals: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Real.Equals: Swift.Hashable where Scalar: Swift.Hashable {}
