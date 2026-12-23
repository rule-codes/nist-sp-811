public import BIPM_International_System_of_Units
public import Rational

extension NIST.SP.`811`.Unit {
    public func value(_ numericalValue: Rational) throws(BIPM.SI.Error) -> BIPM.SI.Value {
        try BIPM.SI.Value(numericalValue * factor, quantity: quantity)
    }

    public func numericalValue(of value: BIPM.SI.Value) throws(BIPM.SI.Error) -> Rational {
        guard value.quantity == quantity else { throw .quantity }
        let coherent = try value.converted(to: quantity.unit)
        do { return try coherent.numericalValue.divided(by: factor) } catch { throw .zero }
    }
}
