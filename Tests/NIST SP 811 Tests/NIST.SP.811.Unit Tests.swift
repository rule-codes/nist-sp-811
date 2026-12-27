import BIPM_International_System_of_Units
import Integer
import NIST_SP_811
import Rational
import Testing

private enum Printed {
    case exact
    case rounded
}

@Suite struct `NIST.SP.811.Unit Tests` {
    private static let table: [(unit: NIST.SP.`811`.Unit, digits: Rational, exponent: Integer, printed: Printed)] = [
        (.fermi, 10, -16, .exact),
        (.micron, 10, -7, .exact),
        (.foot, 3048, -4, .exact),
        (.inch, 254, -4, .exact),
        (.microinch, 254, -10, .exact),
        (.mil, 254, -7, .exact),
        (.pica, 4_233_333, -9, .rounded),
        (.point, 3_527_778, -10, .rounded),
        (.yard, 9144, -4, .exact),
        (.mile, 1_609_344, -3, .exact),
        (.surveyFoot, 3_048_006, -7, .rounded),
        (.fathom, 1_828_804, -6, .rounded),
        (.rod, 5_029_210, -6, .rounded),
        (.chain, 2_011_684, -5, .rounded),
        (.surveyMile, 1_609_347, -3, .rounded),
        (.lightYear, 946073, 10, .rounded),
        (.squareInch, 64516, -8, .exact),
        (.squareFoot, 9_290_304, -8, .exact),
        (.squareYard, 8_361_274, -7, .rounded),
        (.squareMile, 2_589_988, 0, .rounded),
        (.surveySquareMile, 2_589_998, 0, .rounded),
        (.acre, 4_046_873, -3, .rounded),
        (.cubicInch, 1_638_706, -11, .rounded),
        (.cubicFoot, 2_831_685, -8, .rounded),
        (.cubicYard, 7_645_549, -7, .rounded),
        (.cubicMile, 4_168_182, 3, .rounded),
        (.acreFoot, 1_233_489, -3, .rounded),
        (.cord, 3_624_556, -6, .rounded),
        (.registerTon, 2_831_685, -6, .rounded),
        (.stere, 10, -1, .exact),
        (.gallon, 3_785_412, -9, .rounded),
        (.barrel, 1_589_873, -7, .rounded),
        (.liquidQuart, 9_463_529, -10, .rounded),
        (.liquidPint, 4_731_765, -10, .rounded),
        (.cup, 2_365_882, -10, .rounded),
        (.gill, 1_182_941, -10, .rounded),
        (.fluidOunce, 2_957_353, -11, .rounded),
        (.tablespoon, 1_478_676, -11, .rounded),
        (.teaspoon, 4_928_922, -12, .rounded),
        (.bushel, 3_523_907, -8, .rounded),
        (.peck, 8_809_768, -9, .rounded),
        (.dryQuart, 1_101_221, -9, .rounded),
        (.dryPint, 5_506_105, -10, .rounded),
        (.imperialGallon, 454609, -8, .exact),
        (.imperialGill, 1_420_653, -10, .rounded),
        (.imperialFluidOunce, 2_841_306, -11, .rounded),
        (.carat, 20, -5, .exact),
        (.pound, 4_535_924, -7, .rounded),
        (.ounce, 2_834_952, -8, .rounded),
        (.grain, 6_479_891, -11, .exact),
        (.pennyweight, 1_555_174, -9, .rounded),
        (.troyOunce, 3_110_348, -8, .rounded),
        (.troyPound, 3_732_417, -7, .rounded),
        (.shortHundredweight, 4_535_924, -5, .rounded),
        (.longHundredweight, 5_080_235, -5, .rounded),
        (.shortTon, 9_071_847, -4, .rounded),
        (.longTon, 1_016_047, -3, .rounded),
        (.assayTon, 2_916_667, -8, .rounded),
        (.slug, 1_459_390, -5, .rounded),
        (.kilogramForceSecondSquaredPerMeter, 980665, -5, .exact),
        (.dyne, 10, -6, .exact),
        (.kilogramForce, 980665, -5, .exact),
        (.kilopond, 980665, -5, .exact),
        (.poundForce, 4_448_222, -6, .rounded),
        (.ounceForce, 2_780_139, -7, .rounded),
        (.kip, 4_448_222, -3, .rounded),
        (.tonForce, 8_896_443, -3, .rounded),
        (.poundal, 1_382_550, -7, .rounded),
        (.technicalAtmosphere, 980665, -1, .exact),
        (.millibar, 10, 1, .exact),
        (.torr, 1_333_224, -4, .rounded),
        (.dynePerSquareCentimeter, 10, -2, .exact),
        (.millimeterOfWater, 980665, -5, .exact),
        (.centimeterOfWater, 980665, -4, .exact),
        (.inchOfWater, 2_490_889, -4, .rounded),
        (.footOfWater, 2_989_067, -3, .rounded),
        (.gramForcePerSquareCentimeter, 980665, -4, .exact),
        (.kilogramForcePerSquareMeter, 980665, -5, .exact),
        (.kilogramForcePerSquareCentimeter, 980665, -1, .exact),
        (.kilogramForcePerSquareMillimeter, 980665, 1, .exact),
        (.poundalPerSquareFoot, 1_488_164, -6, .rounded),
        (.poundForcePerSquareFoot, 4_788_026, -5, .rounded),
        (.poundForcePerSquareInch, 6_894_757, -3, .rounded),
        (.kipPerSquareInch, 6_894_757, 0, .rounded),
        (.erg, 10, -8, .exact),
        (.internationalTableCalorie, 41868, -4, .exact),
        (.thermochemicalCalorie, 4184, -3, .exact),
        (.internationalTableKilocalorie, 41868, -1, .exact),
        (.thermochemicalKilocalorie, 4184, 0, .exact),
        (.internationalTableBritishThermalUnit, 1_055_056, -3, .rounded),
        (.thermochemicalBritishThermalUnit, 1_054_350, -3, .rounded),
        (.quad, 1_055_056, 12, .rounded),
        (.europeanTherm, 105506, 3, .exact),
        (.therm, 1_054_804, 2, .exact),
        (.tonOfTNT, 4184, 6, .exact),
        (.wattSecond, 10, -1, .exact),
        (.wattHour, 36, 2, .exact),
        (.kilowattHour, 36, 5, .exact),
        (.footPoundForce, 1_355_818, -6, .rounded),
        (.footPoundal, 4_214_011, -8, .rounded),
        (.ergPerSecond, 10, -8, .exact),
        (.footPoundForcePerSecond, 1_355_818, -6, .rounded),
        (.footPoundForcePerMinute, 2_259_697, -8, .rounded),
        (.footPoundForcePerHour, 3_766_161, -10, .rounded),
        (.horsepower, 7_456_999, -4, .rounded),
        (.electricHorsepower, 746, 0, .exact),
    ]

    @Test func `every unit is in the table once`() {
        #expect(Set(Self.table.map(\.unit)) == Set(NIST.SP.`811`.Unit.allCases))
        #expect(Self.table.count == 106)
    }

    @Test func `every factor is the one Appendix B prints`() throws {
        for row in Self.table {
            let step = try Rational(10).raised(to: row.exponent)
            let difference = (row.unit.factor - row.digits * step).absolute
            switch row.printed {
            case .exact: #expect(difference == 0, "\(row.unit)")
            case .rounded: #expect(difference != 0 && difference * 2 <= step, "\(row.unit)")
            }
        }
    }

    @Test func `exact factors of the footnotes`() throws {
        #expect(NIST.SP.`811`.Unit.cubicInch.factor * 1_000_000_000_000 == 16_387_064)
        #expect(NIST.SP.`811`.Unit.pound.factor * 100_000_000 == 45_359_237)
        #expect(NIST.SP.`811`.Unit.poundForce.factor * 10_000_000_000_000 == 44_482_216_152_605)
        #expect(NIST.SP.`811`.Unit.internationalTableBritishThermalUnit.factor * 100_000_000 == 105_505_585_262)
        #expect(NIST.SP.`811`.Unit.internationalTableBritishThermalUnit.factor == 2326 * NIST.SP.`811`.Unit.pound.factor)
    }

    @Test func `relations between units`() {
        typealias Unit = NIST.SP.`811`.Unit
        #expect(12 * Unit.inch.factor == Unit.foot.factor)
        #expect(3 * Unit.foot.factor == Unit.yard.factor)
        #expect(1760 * Unit.yard.factor == Unit.mile.factor)
        #expect(4 * Unit.rod.factor == Unit.chain.factor)
        #expect(80 * Unit.chain.factor == Unit.surveyMile.factor)
        #expect(640 * Unit.acre.factor == Unit.surveySquareMile.factor)
        #expect(1728 * Unit.cubicInch.factor == Unit.cubicFoot.factor)
        #expect(231 * Unit.cubicInch.factor == Unit.gallon.factor)
        #expect(4 * Unit.liquidQuart.factor == Unit.gallon.factor)
        #expect(2 * Unit.cup.factor == Unit.liquidPint.factor)
        #expect(48 * Unit.teaspoon.factor == Unit.cup.factor)
        #expect(8 * Unit.dryQuart.factor == Unit.peck.factor)
        #expect(5 * Unit.imperialFluidOunce.factor == Unit.imperialGill.factor)
        #expect(16 * Unit.ounce.factor == Unit.pound.factor)
        #expect(7000 * Unit.grain.factor == Unit.pound.factor)
        #expect(12 * Unit.troyOunce.factor == Unit.troyPound.factor)
        #expect(20 * Unit.shortHundredweight.factor == Unit.shortTon.factor)
        #expect(20 * Unit.longHundredweight.factor == Unit.longTon.factor)
        #expect(Unit.poundForcePerSquareInch.factor * Unit.squareInch.factor == Unit.poundForce.factor)
    }

    @Test func `the survey foot is longer than the foot by two parts in a million`() {
        typealias Unit = NIST.SP.`811`.Unit
        #expect(Unit.surveyFoot.factor * 999_998 == Unit.foot.factor * 1_000_000)
    }

    @Test func `a value goes to an SI unit and back`() throws {
        let litre = BIPM.SI.Brochure.Unit.litre.expression
        let tank = try NIST.SP.`811`.Unit.gallon.value(10)
        #expect(tank.quantity == .volume)
        #expect(try tank.converted(to: litre).numericalValue * 1_000_000_000 == 37_854_117_840)
        #expect(try NIST.SP.`811`.Unit.gallon.numericalValue(of: tank.converted(to: litre)) == 10)
        #expect(try NIST.SP.`811`.Unit.foot.conversion.applying(to: 10_000) == 3048)
    }

    @Test func `a unit measures the quantity whose section of Appendix B lists it`() {
        typealias Unit = NIST.SP.`811`.Unit
        #expect(
            Dictionary(grouping: Unit.allCases, by: \.quantity).mapValues(\.count)
                == [.length: 16, .area: 6, .volume: 24, .mass: 14, .force: 8, .pressure: 16, .energy: 16, .power: 6]
        )
        let sections: [(quantity: BIPM.SI.Quantity, units: [Unit])] = [
            (.length, [.fermi, .lightYear]),
            (.area, [.squareInch, .acre]),
            (.volume, [.cubicInch, .imperialFluidOunce]),
            (.mass, [.carat, .slug]),
            (.force, [.dyne, .poundal]),
            (.pressure, [.technicalAtmosphere, .torr]),
            (.energy, [.erg, .footPoundal]),
            (.power, [.ergPerSecond, .electricHorsepower]),
        ]
        for (quantity, units) in sections {
            for unit in units { #expect(unit.quantity == quantity, "\(unit)") }
        }
    }

    @Test func `a value of every unit goes to the coherent SI unit and back`() throws {
        for unit in NIST.SP.`811`.Unit.allCases {
            let value = try unit.value(7).converted(to: unit.quantity.unit)
            #expect(value.numericalValue == 7 * unit.factor, "\(unit)")
            #expect(try unit.numericalValue(of: value) == 7, "\(unit)")
        }
    }

    @Test func `a value of another quantity is refused`() throws {
        let mass = try NIST.SP.`811`.Unit.pound.value(1)
        #expect(throws: BIPM.SI.Error.quantity) { try NIST.SP.`811`.Unit.foot.numericalValue(of: mass) }
    }

    @Test func `names and symbols are those of Appendix B`() {
        #expect(NIST.SP.`811`.edition == 2008)
        #expect(NIST.SP.`811`.Unit.pound.name == "pound (avoirdupois)")
        #expect(NIST.SP.`811`.Unit.pound.symbol == "lb")
        #expect(NIST.SP.`811`.Unit.acre.symbol == nil)
        #expect(NIST.SP.`811`.Unit.allCases.allSatisfy { !$0.name.isEmpty && $0.symbol?.isEmpty != true })
        #expect(Set(NIST.SP.`811`.Unit.allCases.map(\.name)).count == 106)
    }
}
