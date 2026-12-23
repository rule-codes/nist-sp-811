public import BIPM_International_System_of_Units
public import Rational

extension NIST.SP.`811` {
    public enum Temperature: CaseIterable, Hashable, Sendable {
        case fahrenheit
        case rankine
    }
}

extension NIST.SP.`811`.Temperature {
    public static let interval: Rational = .ratio(10, 18)

    public static var conversion: BIPM.SI.Conversion { BIPM.SI.Conversion(interval) }

    public var offset: Rational {
        switch self {
        case .fahrenheit: .ratio(45_967, 100)
        case .rankine: 0
        }
    }

    public var name: String {
        switch self {
        case .fahrenheit: "degree Fahrenheit"
        case .rankine: "degree Rankine"
        }
    }

    public var symbol: String {
        switch self {
        case .fahrenheit: "°F"
        case .rankine: "°R"
        }
    }

    public func toKelvin(_ value: Rational) -> Rational { (value + offset) * Self.interval }

    public func fromKelvin(_ value: Rational) -> Rational { value * .ratio(18, 10) - offset }
}
