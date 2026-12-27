internal import Integer
internal import Rational

extension Rational {
    internal static func ratio(_ numerator: Integer, _ denominator: Integer) -> Self {
        let ratio: Self
        do throws(Error) {
            ratio = try Self(numerator: numerator, denominator: denominator)
        } catch {
            preconditionFailure()
        }
        return ratio
    }
}
