// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-6066",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 6066", targets: ["IETF RFC 6066"]),
        .library(name: "IETF RFC 6066 Standard Library Integration", targets: ["IETF RFC 6066 Standard Library Integration"]),
    ],
    traits: [
        .trait(
            name: "Byte",
            description: "IETF RFC 6066 Standard Library Integration, glue to byte"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8446", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 6066",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 8446", package: "ietf-rfc-8446"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Binary", package: "binary"),
            ]
        ),
        .target(
            name: "IETF RFC 6066 Standard Library Integration",
            dependencies: [
                .target(name: "IETF RFC 6066"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Byte"])),
            ]
        ),
        .testTarget(
            name: "IETF RFC 6066 Tests",
            dependencies: [
                .product(name: "IETF RFC 8446", package: "ietf-rfc-8446"),
                .product(name: "Binary", package: "binary"),
                .target(name: "IETF RFC 6066"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 6066 Standard Library Integration Tests",
            dependencies: [
                .target(name: "IETF RFC 6066"),
                .target(name: "IETF RFC 6066 Standard Library Integration"),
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
