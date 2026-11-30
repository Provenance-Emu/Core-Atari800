// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Atari800",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS(.v9)],
    products: [.library(name: "libatari800", targets: ["libatari800"])],
    targets: [
        .binaryTarget(
            name: "libatari800",
            url: "https://github.com/Provenance-Emu/Core-Atari800/releases/download/v0.1.0/libatari800.xcframework.zip",
            checksum: "2fd81a441dfab6f92332c3de5707fab2613c0c0c7dba84fc4126ae48c2014b37"
        )
    ]
)
