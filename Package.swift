// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "BackgroundView",
    platforms: [.macOS(.v26)],
    products: [
        .library(
            name: "BackgroundView",
            targets: ["BackgroundView"]
        ),
    ],
    targets: [
        .target(name: "BackgroundView")
    ],
    swiftLanguageModes: [.v6]
)
