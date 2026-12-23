public import BIPM_International_System_of_Units
public import Rational

extension NIST.SP.`811`.Unit {
    public var conversion: BIPM.SI.Conversion { BIPM.SI.Conversion(factor) }

    public var factor: Rational {
        switch self {
        case .fermi: Rational.ratio(1, 1_000_000_000_000_000)
        case .micron: Rational.ratio(1, 1_000_000)
        case .foot: Rational.ratio(3048, 10_000)
        case .inch: Rational.ratio(254, 10_000)
        case .microinch: Rational.ratio(1, 1_000_000) * Self.inch.factor
        case .mil: Rational.ratio(1, 1000) * Self.inch.factor
        case .pica: Rational.ratio(1, 6) * Self.inch.factor
        case .point: Rational.ratio(1, 72) * Self.inch.factor
        case .yard: 3 * Self.foot.factor
        case .mile: 5280 * Self.foot.factor
        case .surveyFoot: Rational.ratio(1200, 3937)
        case .fathom: 6 * Self.surveyFoot.factor
        case .rod: Rational.ratio(33, 2) * Self.surveyFoot.factor
        case .chain: 66 * Self.surveyFoot.factor
        case .surveyMile: 5280 * Self.surveyFoot.factor
        case .lightYear: 299_792_458 * 86_400 * Rational.ratio(36_525, 100)
        case .squareInch: Self.inch.factor * Self.inch.factor
        case .squareFoot: Self.foot.factor * Self.foot.factor
        case .squareYard: Self.yard.factor * Self.yard.factor
        case .squareMile: Self.mile.factor * Self.mile.factor
        case .surveySquareMile: Self.surveyMile.factor * Self.surveyMile.factor
        case .acre: 43_560 * Self.surveyFoot.factor * Self.surveyFoot.factor
        case .cubicInch: Self.squareInch.factor * Self.inch.factor
        case .cubicFoot: Self.squareFoot.factor * Self.foot.factor
        case .cubicYard: Self.squareYard.factor * Self.yard.factor
        case .cubicMile: Self.squareMile.factor * Self.mile.factor
        case .acreFoot: Self.acre.factor * Self.surveyFoot.factor
        case .cord: 128 * Self.cubicFoot.factor
        case .registerTon: 100 * Self.cubicFoot.factor
        case .stere: 1
        case .gallon: 231 * Self.cubicInch.factor
        case .barrel: 42 * Self.gallon.factor
        case .liquidQuart: Rational.ratio(1, 4) * Self.gallon.factor
        case .liquidPint: Rational.ratio(1, 8) * Self.gallon.factor
        case .cup: 8 * Self.fluidOunce.factor
        case .gill: Rational.ratio(1, 32) * Self.gallon.factor
        case .fluidOunce: Rational.ratio(1, 128) * Self.gallon.factor
        case .tablespoon: Rational.ratio(1, 2) * Self.fluidOunce.factor
        case .teaspoon: Rational.ratio(1, 3) * Self.tablespoon.factor
        case .bushel: Rational.ratio(215_042, 100) * Self.cubicInch.factor
        case .peck: Rational.ratio(1, 4) * Self.bushel.factor
        case .dryQuart: Rational.ratio(1, 32) * Self.bushel.factor
        case .dryPint: Rational.ratio(1, 64) * Self.bushel.factor
        case .imperialGallon: Rational.ratio(454_609, 100_000_000)
        case .imperialGill: Rational.ratio(1, 32) * Self.imperialGallon.factor
        case .imperialFluidOunce: Rational.ratio(1, 160) * Self.imperialGallon.factor
        case .carat: Rational.ratio(2, 10_000)
        case .pound: Rational.ratio(45_359_237, 100_000_000)
        case .ounce: Rational.ratio(1, 16) * Self.pound.factor
        case .grain: Rational.ratio(1, 7000) * Self.pound.factor
        case .pennyweight: 24 * Self.grain.factor
        case .troyOunce: 480 * Self.grain.factor
        case .troyPound: 5760 * Self.grain.factor
        case .shortHundredweight: 100 * Self.pound.factor
        case .longHundredweight: 112 * Self.pound.factor
        case .shortTon: 2000 * Self.pound.factor
        case .longTon: 2240 * Self.pound.factor
        case .assayTon: Rational.ratio(2000 * 7000, 480 * 1_000_000)
        case .slug: Self.poundForce.factor * Rational.ratio(10_000, 3048)
        case .kilogramForceSecondSquaredPerMeter: BIPM.SI.Convention.gravity
        case .dyne: Rational.ratio(1, 100_000)
        case .kilogramForce: BIPM.SI.Convention.gravity
        case .kilopond: BIPM.SI.Convention.gravity
        case .poundForce: Self.pound.factor * BIPM.SI.Convention.gravity
        case .ounceForce: Rational.ratio(1, 16) * Self.poundForce.factor
        case .kip: 1000 * Self.poundForce.factor
        case .tonForce: 2000 * Self.poundForce.factor
        case .poundal: Self.pound.factor * Self.foot.factor
        case .technicalAtmosphere: 10_000 * BIPM.SI.Convention.gravity
        case .millibar: 100
        case .torr: Rational.ratio(101_325, 760)
        case .dynePerSquareCentimeter: 10_000 * Self.dyne.factor
        case .millimeterOfWater: BIPM.SI.Convention.gravity
        case .centimeterOfWater: 10 * Self.millimeterOfWater.factor
        case .inchOfWater: 1000 * Self.inch.factor * Self.millimeterOfWater.factor
        case .footOfWater: 12 * Self.inchOfWater.factor
        case .gramForcePerSquareCentimeter: 10 * BIPM.SI.Convention.gravity
        case .kilogramForcePerSquareMeter: BIPM.SI.Convention.gravity
        case .kilogramForcePerSquareCentimeter: 10_000 * BIPM.SI.Convention.gravity
        case .kilogramForcePerSquareMillimeter: 1_000_000 * BIPM.SI.Convention.gravity
        case .poundalPerSquareFoot: Self.poundal.factor * Rational.ratio(10_000 * 10_000, 3048 * 3048)
        case .poundForcePerSquareFoot: Self.poundForce.factor * Rational.ratio(10_000 * 10_000, 3048 * 3048)
        case .poundForcePerSquareInch: 144 * Self.poundForcePerSquareFoot.factor
        case .kipPerSquareInch: 1000 * Self.poundForcePerSquareInch.factor
        case .erg: Rational.ratio(1, 10_000_000)
        case .internationalTableCalorie: Rational.ratio(41_868, 10_000)
        case .thermochemicalCalorie: Rational.ratio(4184, 1000)
        case .internationalTableKilocalorie: 1000 * Self.internationalTableCalorie.factor
        case .thermochemicalKilocalorie: 1000 * Self.thermochemicalCalorie.factor
        case .internationalTableBritishThermalUnit: Rational.ratio(105_505_585_262, 100_000_000)
        case .thermochemicalBritishThermalUnit: 1000 * Self.thermochemicalCalorie.factor * Self.pound.factor * NIST.SP.`811`.Temperature.interval
        case .quad: 1_000_000_000_000_000 * Self.internationalTableBritishThermalUnit.factor
        case .europeanTherm: 105_506_000
        case .therm: 105_480_400
        case .tonOfTNT: 4_184_000_000
        case .wattSecond: 1
        case .wattHour: 3600
        case .kilowattHour: 3_600_000
        case .footPoundForce: Self.foot.factor * Self.poundForce.factor
        case .footPoundal: Self.foot.factor * Self.poundal.factor
        case .ergPerSecond: Self.erg.factor
        case .footPoundForcePerSecond: Self.footPoundForce.factor
        case .footPoundForcePerMinute: Rational.ratio(1, 60) * Self.footPoundForce.factor
        case .footPoundForcePerHour: Rational.ratio(1, 3600) * Self.footPoundForce.factor
        case .horsepower: 550 * Self.footPoundForcePerSecond.factor
        case .electricHorsepower: 746
        }
    }
}
