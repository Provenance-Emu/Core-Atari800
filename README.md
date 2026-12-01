# Core-Atari800

Static Atari800 engine for Apple platforms. Provenance's Swift and Objective-C
wrappers live in the Provenance repository.

Add `https://github.com/Provenance-Emu/Core-Atari800.git` at version `0.1.2`
and depend on the `libatari800` product.

The XCFramework installs all exported headers and its module map under
`Headers/libatari800/`. Import `libatari800` or use qualified header paths.

| Platform | Minimum OS | Architectures |
| --- | --- | --- |
| iOS | 17 | arm64 device, arm64 and x86_64 simulator |
| tvOS | 17 | arm64 device, arm64 and x86_64 simulator |
| macOS | 14 | arm64 and x86_64 |
| Mac Catalyst | 17 | arm64 and x86_64 |
| visionOS | 1 | arm64 device and simulator |
| watchOS | 9 | arm64_32 device, arm64 and x86_64 simulator |

These are engine build targets. Provenance determines platform availability
for its wrappers and app separately.

## Build and release

The `atari800` submodule pins the corresponding engine source.
`engine.json` records the commit, source allowlist, compiler flags and
exported headers. The XCFramework includes the engine license.

1. Update the submodule and `engine.json` together. Review the upstream build
   definitions and update the source list and headers as needed.
2. Run **Package XCFramework** on the source revision. The workflow builds and
   links a consumer for every listed architecture and runs a macOS SwiftPM
   consumer. Download the `xcframework` workflow artifact.
3. Update the versioned URL and checksum in `Package.swift`, commit, and push
   a new version tag. Use the exact ZIP from the verified build.
4. From the package checkout, run the shared
   `scripts/publish-binary.sh Provenance-Emu/Core-Atari800 TAG ARTIFACT_DIRECTORY`
   from [Core-Stella](https://github.com/Provenance-Emu/Core-Stella). It checks
   the manifest and checksum, attaches the files to a draft, and publishes
   with GitHub immutable releases enabled.

Consumers can report the exact engine revision from the GitHub release notes.
