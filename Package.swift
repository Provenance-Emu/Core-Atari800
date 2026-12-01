// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Atari800",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS(.v9)],
    products: [.library(name: "libatari800", targets: ["libatari800"])],
    targets: [
        .binaryTarget(
            name: "libatari800",
            url: "https://github.com/Provenance-Emu/Core-Atari800/releases/download/v0.1.1/libatari800.xcframework.zip",
            checksum: "2f9b1d199b996a966718385116b7acf78abb2a0e4ea3ea856f8aaac71d8d58f3"
        )
    ]
)
