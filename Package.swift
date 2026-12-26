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
        .binaryTarget(name: "AetherLibavcodec", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibavcodec.xcframework.zip", checksum: "c71cc354cb01e311f4a435bf8cbf8f2be570451236250725c9815fa4d609edf5"),
        .binaryTarget(name: "AetherLibavformat", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibavformat.xcframework.zip", checksum: "a19a54e6af740dca3d5b8cdaaa91aea15539f5af9319738656b765941dd0413e"),
        .binaryTarget(name: "AetherLibavutil", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibavutil.xcframework.zip", checksum: "734958023cb6454dc10bf0b65f7be04e68bfa0035789e6de405b3dd3ffc63427"),
        .binaryTarget(name: "AetherLibswresample", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibswresample.xcframework.zip", checksum: "52633cb1925d0e8d16bf7be8a3070e881e0254e08a7b5e79e0a9945ecbb1e463"),
        .binaryTarget(name: "AetherLibswscale", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibswscale.xcframework.zip", checksum: "cc1cd063988aa9ece0876163490fa0cdb051dd719780edf61ad854dc313ac812"),
        .binaryTarget(name: "AetherLibdav1d", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibdav1d.xcframework.zip", checksum: "1e0b685a130f3fc5bbdfcd8b78f0750423a77e869686a93ddc2ffb70c47622da"),
        .binaryTarget(name: "AetherLibavfilter", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibavfilter.xcframework.zip", checksum: "d93868633be18fd596705c7cfae26189a52a2fec587ff8609298a75d68ad1131"),
        .binaryTarget(name: "AetherLibzimg", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibzimg.xcframework.zip", checksum: "6d198658c3c380e3e5f56e0ed98250acf0975020d35f5cddf5c865691e4fa807"),
        .binaryTarget(name: "AetherLibzvbi", url: "https://github.com/superuser404notfound/FFmpegBuild/releases/download/4.4.0/AetherLibzvbi.xcframework.zip", checksum: "b17bfbfac521cd1af30cc03ea0397ad3e4fb0c96a6509bee8293501a52d91f6d"),
    ]
)
