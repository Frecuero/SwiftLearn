// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LessonsFeature",
    defaultLocalization: "en",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [
        .library(name: "LessonsFeature", targets: ["LessonsFeature"])
    ],
    dependencies: [
        .package(path: "../Core")
    ],
    targets: [
        .target(
            name: "LessonsFeature",
            dependencies: ["Core"],
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "LessonsFeatureTests",
            dependencies: ["LessonsFeature", "Core"]
        )
    ]
)
