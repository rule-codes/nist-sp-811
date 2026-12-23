internal import Integer
internal import Rational

extension Rational {
    internal static func ratio(_ numerator: Integer, _ denominator: Integer) -> Self {
        do {
            return try Self(numerator: numerator, denominator: denominator)
        } catch {
            preconditionFailure()
        }
    }
}
