// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Pulsar",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Pulsar", targets: ["Pulsar"]),
    ],
    dependencies: [
        .package(path: "PulseCore"),
    ],
    targets: [
        .target(
            name: "Pulsar",
            dependencies: ["PulseCore"],
            path: "Pulsar",
            exclude: ["Info.plist", "Assets.xcassets"],
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
    ]
)
