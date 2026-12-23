import BIPM_International_System_of_Units
import NIST_SP_811
import Rational
import Testing

@Suite struct `NIST.SP.811.Temperature Tests` {
    private func celsius(_ fahrenheit: Rational) -> Rational {
        BIPM.SI.Celsius.fromKelvin(NIST.SP.`811`.Temperature.fahrenheit.toKelvin(fahrenheit))
    }

    @Test func `Fahrenheit meets Celsius at the freezing point and at minus 40`() {
        #expect(celsius(32) == 0)
        #expect(celsius(212) == 100)
        #expect(celsius(-40) == -40)
    }

    @Test func `both scales start at absolute zero`() throws {
        #expect(NIST.SP.`811`.Temperature.rankine.toKelvin(0) == 0)
        #expect(NIST.SP.`811`.Temperature.fahrenheit.fromKelvin(0) * 100 == -45_967)
        #expect(NIST.SP.`811`.Temperature.rankine.fromKelvin(100) == 180)
    }

    @Test func `a temperature goes to kelvin and back`() {
        for scale in NIST.SP.`811`.Temperature.allCases {
            #expect(scale.fromKelvin(scale.toKelvin(451)) == 451)
        }
    }

    @Test func `an interval is five ninths of a kelvin`() throws {
        #expect(NIST.SP.`811`.Temperature.interval * 9 == 5)
        #expect(try NIST.SP.`811`.Temperature.conversion.applying(to: 9) == 5)
    }

    @Test func `names and symbols`() {
        #expect(NIST.SP.`811`.Temperature.allCases.map(\.name) == ["degree Fahrenheit", "degree Rankine"])
        #expect(NIST.SP.`811`.Temperature.allCases.map(\.symbol) == ["°F", "°R"])
    }
}
