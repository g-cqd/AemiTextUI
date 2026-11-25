// swift-tools-version: 6.4
import PackageDescription

let strictSettings: [SwiftSetting] = [
    .swiftLanguageMode(.v6),
    .treatAllWarnings(as: .error),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility")
]

let package = Package(
    name: "AemiTextUI",
    platforms: [.macOS(.v15)],
    products: [
        .library(name: "AemiTextRendering", targets: ["AemiTextRendering"]),
        .library(name: "AemiTextCanvas", targets: ["AemiTextCanvas"]),
        .library(name: "AemiTextStyling", targets: ["AemiTextStyling"]),
        .library(name: "AemiTextScroll", targets: ["AemiTextScroll"])
    ],
    targets: [
        .target(name: "AemiTextRendering", swiftSettings: strictSettings),
        .testTarget(
            name: "AemiTextRenderingTests",
            dependencies: ["AemiTextRendering"],
            swiftSettings: strictSettings
        ),
        .target(name: "AemiTextCanvas", dependencies: ["AemiTextRendering"], swiftSettings: strictSettings),
        .testTarget(
            name: "AemiTextCanvasTests",
            dependencies: ["AemiTextCanvas", "AemiTextRendering"],
            swiftSettings: strictSettings
        ),
        .target(name: "AemiTextStyling", swiftSettings: strictSettings),
        .testTarget(
            name: "AemiTextStylingTests",
            dependencies: ["AemiTextStyling"],
            swiftSettings: strictSettings
        ),
        .target(name: "AemiTextScroll", swiftSettings: strictSettings),
        .testTarget(
            name: "AemiTextScrollTests",
            dependencies: ["AemiTextScroll"],
            swiftSettings: strictSettings
        )
    ]
)
