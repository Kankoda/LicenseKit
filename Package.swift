// swift-tools-version:6.2

import PackageDescription

let package = Package(
    name: "LicenseKit",
    platforms: [
        .iOS(.v16),
        .macOS(.v14),
        .tvOS(.v16),
        .watchOS(.v10),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "LicenseKit",
            targets: ["LicenseKit"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "LicenseKit",
            url: "https://github.com/Kankoda/LicenseKit-Binaries/releases/download/2.4.3/LicenseKit.zip",
            checksum: "d5db510f303efec6ce24f4c885b08505f3cc619c3be5175a3ff33ff2cd2031e9"
        )
    ]
)
