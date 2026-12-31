// swift-tools-version: 6.0

import PackageDescription

// The frameworks ship under an `Aether` prefix. SwiftPM target names and
// product names are unique across the whole dependency graph, and every other
// FFmpeg packaged for Apple platforms (FFmpegKit and its forks, MobileVLCKit,
// the mpv builds) declares targets named Libavcodec, Libavformat and friends.
// Sharing those names made this package unresolvable next to any of them, and
// the frameworks then collided a second time on one install name inside
// App.app/Frameworks/. The prefix settles both, and `otool -L` says which
// FFmpeg answered without anyone having to guess.
let package = Package(
    name: "FFmpegBuild",
    platforms: [
        .iOS(.v16),
        .tvOS(.v16),
        .macOS(.v14),
        .visionOS(.v1),
    ],
    products: [
        .library(
            name: "AetherFFmpegBuild",
            targets: ["AetherFFmpegBuild"]
        ),
        // Individual libraries for consumers that want fine-grained control
        .library(name: "AetherLibavcodec", targets: ["AetherLibavcodec"]),
        .library(name: "AetherLibavformat", targets: ["AetherLibavformat"]),
        .library(name: "AetherLibavutil", targets: ["AetherLibavutil"]),
        .library(name: "AetherLibswresample", targets: ["AetherLibswresample"]),
        .library(name: "AetherLibswscale", targets: ["AetherLibswscale"]),
        .library(name: "AetherLibdav1d", targets: ["AetherLibdav1d"]),
        .library(name: "AetherLibavfilter", targets: ["AetherLibavfilter"]),
        .library(name: "AetherLibzimg", targets: ["AetherLibzimg"]),
        .library(name: "AetherLibzvbi", targets: ["AetherLibzvbi"]),
    ],
    targets: [
        // Umbrella target that links all FFmpeg libraries + dav1d + system frameworks
        .target(
            name: "AetherFFmpegBuild",
            dependencies: [
                "AetherLibavcodec",
                "AetherLibavformat",
                "AetherLibavutil",
                "AetherLibswresample",
                "AetherLibswscale",
                "AetherLibavfilter",
                "AetherLibdav1d",
                "AetherLibzimg",
                "AetherLibzvbi",
            ],
            path: "Sources/AetherFFmpegBuild",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("VideoToolbox"),
                .linkedLibrary("z"),
                .linkedLibrary("bz2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("c++"),
            ]
        ),
        // Prebuilt xcframeworks (created by build.sh)
        .binaryTarget(name: "AetherLibavcodec", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibavcodec.xcframework.zip", checksum: "cda2acb50b38161e889a009532187e95195f973383b21e8895b7c85df8b388d5"),
        .binaryTarget(name: "AetherLibavformat", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibavformat.xcframework.zip", checksum: "643235ebe5267ce7c00ff12f42f716287c3ff5bcfbf2b5b8b8546d46cfca6f0c"),
        .binaryTarget(name: "AetherLibavutil", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibavutil.xcframework.zip", checksum: "95efaf91d17e806c3a7747b3ae5e39618db3740d9eb4f2be732ac514c4e718a0"),
        .binaryTarget(name: "AetherLibswresample", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibswresample.xcframework.zip", checksum: "09fd50b861c6865524075507347f9b675373a4cb3a08512fe961bd243e605476"),
        .binaryTarget(name: "AetherLibswscale", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibswscale.xcframework.zip", checksum: "7add6d884728cd8dfe7283c834ccc0dbd8684732c015f6eb9a9407a0290e331a"),
        .binaryTarget(name: "AetherLibdav1d", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibdav1d.xcframework.zip", checksum: "6eb2d99e26b66893d2e5fbd67ba60ff9cec81c9594cd413aa6cbaa7dac5f7e6b"),
        .binaryTarget(name: "AetherLibavfilter", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibavfilter.xcframework.zip", checksum: "3853cefab624fee3766d036a7dc33e32c8f11b1b6895ff323b7f301c5b56e4c4"),
        .binaryTarget(name: "AetherLibzimg", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibzimg.xcframework.zip", checksum: "3bea651549586bf7d2a66384d137d063d287ec2550fe6ee135a94871afcbb0e6"),
        .binaryTarget(name: "AetherLibzvbi", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.5.0/AetherLibzvbi.xcframework.zip", checksum: "49c8be306f240fcf2dcc599a6fbd9e307e8108737533f30f4125066b8b92a95f"),
    ]
)
