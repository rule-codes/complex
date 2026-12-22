public import Tolerance

extension Complex.Number {

    public struct Equals: Sendable {
        @usableFromInline
        let complex: Complex.Number<Scalar>

        @usableFromInline
        internal init(_ complex: Complex.Number<Scalar>) {
            self.complex = complex
        }
    }
}

extension Complex.Number {

    @inlinable
    public var equals: Equals {
        Equals(self)
    }
}

extension Complex.Number.Equals where Scalar: BinaryFloatingPoint {
    @inlinable
    public func approximate(
        _ other: Complex.Number<Scalar>,
        tolerance: Complex.Real<Scalar>
    ) -> Bool {
        approximate(other, absolute: tolerance)
    }

    @inlinable
    public func approximate(
        _ other: Complex.Number<Scalar>,
        absolute: Complex.Real<Scalar>,
        relative: Complex.Real<Scalar> = .zero
    ) -> Bool {
        let allowance: Tolerance<Scalar>
        do throws(Tolerance<Scalar>.Error) {
            allowance = try Tolerance<Scalar>(absolute: absolute.value, relative: relative.value)
        } catch {
            return false
        }
        if complex == other { return true }
        guard complex.isFinite && other.isFinite else { return false }
        let x = complex.real.value
        let y = complex.imaginary.value
        let u = other.real.value
        let v = other.imaginary.value
        let dx = x - u
        let dy = y - v
        let distance = Complex.Number<Scalar>._hypot(dx, dy)
        if distance.isFinite && distance <= allowance.absolute { return true }
        if allowance.relative == 0 { return false }
        let scale = max(max(x.magnitude, y.magnitude), max(u.magnitude, v.magnitude))
        guard scale != 0 else { return true }
        let sx = dx.isFinite ? dx / scale : x / scale - u / scale
        let sy = dy.isFinite ? dy / scale : y / scale - v / scale
        let scaledDistance = Complex.Number<Scalar>._hypot(sx, sy)
        let scaledLength = max(
            Complex.Number<Scalar>._hypot(x / scale, y / scale),
            Complex.Number<Scalar>._hypot(u / scale, v / scale)
        )
        return scaledDistance <= allowance.absolute / scale + allowance.relative * scaledLength
    }
}

extension Complex.Number.Equals: Swift.Equatable where Scalar: Swift.Equatable {}
extension Complex.Number.Equals: Swift.Hashable where Scalar: Swift.Hashable {}
