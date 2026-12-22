public import Tolerance

extension Complex.Imaginary {

    public struct Equals {
        @usableFromInline
        let imaginary: Complex.Imaginary<Scalar>

        @usableFromInline
        internal init(_ imaginary: Complex.Imaginary<Scalar>) {
            self.imaginary = imaginary
        }
    }
}

extension Complex.Imaginary.Equals: Swift::Sendable where Scalar: Swift::Sendable {}

extension Complex.Imaginary {

    @inlinable
    public var equals: Equals {
        Equals(self)
    }
}

extension Complex.Imaginary.Equals where Scalar: BinaryFloatingPoint {

    @inlinable
    public func approximate(
        _ other: Complex.Imaginary<Scalar>,
        tolerance: Complex.Real<Scalar>
    ) -> Bool {
        approximate(other, absolute: tolerance)
    }

    @inlinable
    public func approximate(
        _ other: Complex.Imaginary<Scalar>,
        absolute: Complex.Real<Scalar>,
        relative: Complex.Real<Scalar> = .zero
    ) -> Bool {
        do throws(Tolerance<Scalar>.Error) {
            return try Tolerance<Scalar>(absolute: absolute.value, relative: relative.value)
                .contains(imaginary.value, other.value)
        } catch {
            return false
        }
    }
}

extension Complex.Imaginary.Equals: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Imaginary.Equals: Swift.Hashable where Scalar: Swift.Hashable {}
