// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "layout",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Layout", targets: ["Layout"]),
        .library(
            name: "Layout Standard Library Integration",
            targets: ["Layout Standard Library Integration"]
        ),
        .library(
            name: "Layout Apple Foundation Integration",
            targets: ["Layout Apple Foundation Integration"]
        ),
    ],
    traits: [
        .trait(name: "Boundary", description: "Boundary integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/boundary", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/axis",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/direction",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/geometry",
            branch: "main"
        ),
    ],
    targets: [
        .testTarget(
            name: "Layout Boundary Tests",
            dependencies: [
                .target(name: "Layout"),
                .product(name: "Boundary", package: "boundary"),
            ],
            path: "Tests/Layout Boundary Tests"
        ),
        .target(
            name: "Layout",
            dependencies: [
                .product(name: "Boundary", package: "boundary"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Tagged", package: "tagged"),
            ]
        ),
        .target(
            name: "Layout Standard Library Integration",
            dependencies: [
                .target(name: "Layout"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Tagged", package: "tagged"),
            ]
        ),
        .target(
            name: "Layout Apple Foundation Integration",
            dependencies: [
                .target(name: "Layout"),
                .target(name: "Layout Standard Library Integration"),
            ]
        ),
        .testTarget(
            name: "Layout Tests",
            dependencies: [
                .target(name: "Layout"),
                .target(name: "Layout Standard Library Integration"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Geometry", package: "geometry"),
                .product(
                    name: "Tagged",
                    package: "tagged"
                ),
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
