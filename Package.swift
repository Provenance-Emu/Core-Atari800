// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Atari800",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS(.v9)],
    products: [.library(name: "libatari800", targets: ["libatari800"])],
    targets: [
        .binaryTarget(
            name: "libatari800",
            url: "https://github.com/Provenance-Emu/Core-Atari800/releases/download/v0.1.3/libatari800.xcframework.zip",
            checksum: "d504e321c5da468576573d736c913d823c5e53760fb0a1f1b07d9e3cff0a147b"
        )
    ]
)
