// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "sam-launcher",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .executable(
            name: "sam-launcher",
            targets: ["sam-launcher"]
        )
    ],
    targets: [
        .executableTarget(
            name: "sam-launcher"
        )
    ]
)
