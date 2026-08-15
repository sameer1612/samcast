// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "samcast",
    platforms: [
        .macOS(.v26)
    ],
    targets: [
        .executableTarget(
            name: "samcast"
        )
    ],
    swiftLanguageModes: [.v6]
)
