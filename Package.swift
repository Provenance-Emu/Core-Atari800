// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Atari800",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS(.v9)],
    products: [.library(name: "libatari800", targets: ["libatari800"])],
    targets: [
        .binaryTarget(
            name: "libatari800",
            url: "https://github.com/Provenance-Emu/Core-Atari800/releases/download/v0.1.2/libatari800.xcframework.zip",
            checksum: "94e584c728d99af2f800b1f3f96c6a2054416f9a69f2b2c20cfa4cb3b39aaecd"
        )
    ]
)
