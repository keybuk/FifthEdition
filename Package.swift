// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "FifthEdition",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
    ],
    products: [
        .library(
            name: "FifthEdition",
            targets: ["FifthEdition"],
        ),
        .library(
            name: "FifthEditionUI",
            targets: ["FifthEditionUI"],
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-algorithms", from: "1.2.0"),
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.0.0"),
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.1.0"),
        .package(url: "https://github.com/gohanlon/swift-memberwise-init-macro.git", from: "1.0.0"),
        .package(url: "https://github.com/keybuk/RawRepresentableOptions", branch: "main"),
    ],
    targets: [
        .target(
            name: "FifthEdition",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "MemberwiseInit", package: "swift-memberwise-init-macro"),
                .product(name: "RawRepresentableOptions", package: "RawRepresentableOptions"),
            ],
            resources: [
                .copy("FifthEdition.docc"),
                .process("Localizable.xcstrings"),
            ],
        ),
        .testTarget(
            name: "FifthEditionTests",
            dependencies: ["FifthEdition"],
        ),
        .target(
            name: "FifthEditionUI",
            dependencies: [
                "FifthEdition",
            ],
            resources: [
                .copy("FifthEditionUI.docc"),
                .process("Localizable.xcstrings"),
            ],
        ),
        .testTarget(
            name: "FifthEditionUITests",
            dependencies: ["FifthEditionUI"],
        ),
        .executableTarget(
            name: "ParseTool",
            dependencies: [
                "FifthEdition",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
        ),
    ],
)
