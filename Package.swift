// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "complex",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Complex", targets: ["Complex"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/multiplication", branch: "main"),
        .package(url: "https://github.com/rule-codes/addition", branch: "main"),
        .package(url: "https://github.com/rule-codes/exponential", branch: "main"),
        .package(url: "https://github.com/rule-codes/trigonometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/tolerance", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/angle",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Complex",
            dependencies: [
                .product(name: "Multiplication", package: "multiplication"),
                .product(name: "Addition", package: "addition"),
                .product(name: "Exponential", package: "exponential"),
                .product(name: "Trigonometry", package: "trigonometry"),
                .product(name: "Tolerance", package: "tolerance"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Complex"
        ),
        .testTarget(
            name: "Complex Tests",
            dependencies: [
                .target(name: "Complex"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Complex Tests"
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
