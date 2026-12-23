public import BIPM_International_System_of_Units

extension NIST.SP.`811`.Unit {
    public var quantity: BIPM.SI.Quantity {
        switch self {
        case .fermi, .micron, .foot, .inch, .microinch, .mil, .pica, .point, .yard, .mile, .surveyFoot, .fathom, .rod, .chain,
            .surveyMile, .lightYear:
            .length

        case .squareInch, .squareFoot, .squareYard, .squareMile, .surveySquareMile, .acre:
            .area

        case .cubicInch, .cubicFoot, .cubicYard, .cubicMile, .acreFoot, .cord, .registerTon, .stere, .gallon, .barrel, .liquidQuart,
            .liquidPint, .cup, .gill, .fluidOunce, .tablespoon, .teaspoon, .bushel, .peck, .dryQuart, .dryPint, .imperialGallon,
            .imperialGill, .imperialFluidOunce:
            .volume

        case .carat, .pound, .ounce, .grain, .pennyweight, .troyOunce, .troyPound, .shortHundredweight, .longHundredweight,
            .shortTon, .longTon, .assayTon, .slug, .kilogramForceSecondSquaredPerMeter:
            .mass

        case .dyne, .kilogramForce, .kilopond, .poundForce, .ounceForce, .kip, .tonForce, .poundal:
            .force

        case .technicalAtmosphere, .millibar, .torr, .dynePerSquareCentimeter, .millimeterOfWater, .centimeterOfWater, .inchOfWater,
            .footOfWater, .gramForcePerSquareCentimeter, .kilogramForcePerSquareMeter, .kilogramForcePerSquareCentimeter,
            .kilogramForcePerSquareMillimeter, .poundalPerSquareFoot, .poundForcePerSquareFoot, .poundForcePerSquareInch,
            .kipPerSquareInch:
            .pressure

        case .erg, .internationalTableCalorie, .thermochemicalCalorie, .internationalTableKilocalorie, .thermochemicalKilocalorie,
            .internationalTableBritishThermalUnit, .thermochemicalBritishThermalUnit, .quad, .europeanTherm, .therm, .tonOfTNT,
            .wattSecond, .wattHour, .kilowattHour, .footPoundForce, .footPoundal:
            .energy

        case .ergPerSecond, .footPoundForcePerSecond, .footPoundForcePerMinute, .footPoundForcePerHour, .horsepower,
            .electricHorsepower:
            .power
        }
    }
}
