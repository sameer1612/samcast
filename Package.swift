// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "samcast",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .executable(
            name: "samcast",
            targets: ["samcast"]
        )
    ],
    targets: [
        .executableTarget(
            name: "samcast"
        )
    ]
)
