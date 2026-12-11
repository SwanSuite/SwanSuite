// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwanSuite",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
        .tvOS(.v17),
        .watchOS(.v9)
    ],
    products: [
        .library(name: "SwanSuite", targets: ["SwanSuite"])
    ],
    dependencies: [
        .package(url: "https://github.com/SwanSuite/SwanCore", from: "1.2.0"),
        .package(url: "https://github.com/SwanSuite/SwanDevice", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/SwanGraph", from: "1.1.0"),
        .package(url: "https://github.com/SwanSuite/SwanKeychain", from: "1.1.0"),
        .package(url: "https://github.com/SwanSuite/SwanList", from: "1.2.0"),
        .package(url: "https://github.com/SwanSuite/SwanListIndex", from: "1.1.0"),
        .package(url: "https://github.com/SwanSuite/SwanTree", from: "1.3.0"),
        .package(url: "https://github.com/SwanSuite/SwanUIKit", from: "1.0.1")
    ],
    targets: [
        .target(
            name: "SwanSuite",
            dependencies: [
                .product(name: "SwanCore", package: "SwanCore"),
                .product(
                    name: "SwanDevice",
                    package: "SwanDevice",
                    condition: .when(platforms: [.iOS, .macOS, .tvOS])
                ),
                .product(name: "SwanGraph", package: "SwanGraph"),
                .product(name: "SwanKeychain", package: "SwanKeychain"),
                .product(name: "SwanList", package: "SwanList"),
                .product(name: "SwanListIndex", package: "SwanListIndex"),
                .product(name: "SwanTree", package: "SwanTree"),
                .product(
                    name: "SwanUIKit",
                    package: "SwanUIKit",
                    condition: .when(platforms: [.iOS, .tvOS])
                )
            ]
        )
    ]
)
