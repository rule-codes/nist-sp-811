// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nist-sp-811",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NIST SP 811", targets: ["NIST SP 811"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bipm-international-system-of-units", branch: "main"),
        .package(url: "https://github.com/rule-codes/integer", branch: "main"),
        .package(url: "https://github.com/rule-codes/nist-sp", branch: "main"),
        .package(url: "https://github.com/rule-codes/rational", branch: "main"),
    ],
    targets: [
        .target(
            name: "NIST SP 811",
            dependencies: [
                .product(name: "BIPM International System of Units", package: "bipm-international-system-of-units"),
                .product(name: "Integer", package: "integer"),
                .product(name: "NIST SP", package: "nist-sp"),
                .product(name: "Rational", package: "rational"),
            ]
        ),
        .testTarget(
            name: "NIST SP 811 Tests",
            dependencies: [
                .target(name: "NIST SP 811"),
                .product(name: "BIPM International System of Units", package: "bipm-international-system-of-units"),
                .product(name: "Integer", package: "integer"),
                .product(name: "Rational", package: "rational"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
