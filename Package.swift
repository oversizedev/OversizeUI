// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.
// swiftlint:disable all

import PackageDescription

let package = Package(
    name: "OversizeUI",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2),
    ],
    products: [
        .library(
            name: "OversizeUI",
            targets: ["OversizeUI"]
        ),
    ],
    /*
         dependencies: [
            .package(url: "https://github.com/SwiftGen/SwiftGenPlugin", .upToNextMajor(from: "6.6.2")),
        ],
        */
    targets: [
        .target(
            name: "OversizeUI",
            dependencies: [],
            resources: [.process("Resources")]
            /*
              plugins: [
                 .plugin(name: "SwiftGenPlugin", package: "SwiftGenPlugin"),
             ]
             */
        ),
        .testTarget(name: "OversizeUITests", dependencies: ["OversizeUI"]),
    ]
)
