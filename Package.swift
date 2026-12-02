// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "property",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Property", targets: ["Property"]),
        .library(name: "Property Foundation Integration", targets: ["Property Foundation Integration"]),
        .library(name: "Property Test Support", targets: ["Property Test Support"]),
        .library(
            name: "Range",
            targets: ["Range"]
        ),
        .library(
            name: "Range Standard Library Integration",
            targets: ["Range Standard Library Integration"]
        ),
        .library(
            name: "Range Apple Foundation Integration",
            targets: ["Range Apple Foundation Integration"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/carrier",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Property",
            dependencies: [
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Property"
        ),

        .target(
            name: "Property Foundation Integration",
            dependencies: [
                .target(name: "Property")
            ],
            path: "Sources/Property Foundation Integration"
        ),
        .target(
            name: "Property Test Support",
            dependencies: [
                .target(name: "Property")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Property Tests",
            dependencies: [
                .target(name: "Property"),
                .target(name: "Property Test Support"),
            ],
            path: "Tests/Property Tests"
        ),
        .testTarget(
            name: "Consolidated Property Carrier Tests",
            dependencies: [

                .target(name: "Property"),
                .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Consolidated swift-property-carrier"
        ),
        .testTarget(
            name: "Consolidated Property Ownership Tests",
            dependencies: [

                .target(name: "Property"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Consolidated swift-property-ownership"
        ),
        .target(
            name: "Range",
            dependencies: [
                .target(name: "Property")
            ]
        ),
        .target(
            name: "Range Standard Library Integration",
            dependencies: [.target(name: "Range")]
        ),
        .target(
            name: "Range Apple Foundation Integration",
            dependencies: [
                .target(name: "Range"),
                .target(name: "Range Standard Library Integration"),
            ]
        ),
        .testTarget(
            name: "Range Tests",
            dependencies: [
                .target(name: "Range")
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
