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
        .package(url: "https://github.com/SwanSuite/Sgraphs", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/LinkedList", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/LinkedListIndex", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Strees", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Sweecrets", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Swaccess", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Swicture", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Sweech", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Swuite", from: "1.0.0")
    ],
    targets: [
        .target(
            name: "SwanSuite",
            dependencies: [
                .product(name: "SwanCore", package: "SwanCore"),
                .product(name: "Sgraphs", package: "Sgraphs"),
                .product(name: "LinkedList", package: "LinkedList"),
                .product(name: "LinkedListIndex", package: "LinkedListIndex"),
                .product(name: "Strees", package: "Strees"),
                .product(name: "Sweecrets", package: "Sweecrets"),
                .product(
                    name: "Swaccess",
                    package: "Swaccess",
                    condition: .when(platforms: [.macOS, .iOS, .tvOS])
                ),
                .product(
                    name: "Swicture",
                    package: "Swicture",
                    condition: .when(platforms: [.iOS])
                ),
                .product(
                    name: "Sweech",
                    package: "Sweech",
                    condition: .when(platforms: [.macOS, .iOS])
                ),
                .product(
                    name: "Swuite",
                    package: "Swuite",
                    condition: .when(platforms: [.iOS, .tvOS])
                )
            ]
        )
    ]
)
