# FFmpegBuild-SPM

The small SwiftPM package for [FFmpegBuild](https://github.com/superuser404notfound/FFmpegBuild). Same frameworks, same version numbers, but a fresh
checkout downloads one release instead of the whole binary history.

```swift
.package(url: "https://github.com/superuser404notfound/FFmpegBuild-SPM", from: "4.5.0")

// Target:
.product(name: "AetherFFmpegBuild", package: "FFmpegBuild-SPM")
```

Use this package or FFmpegBuild, never both in one app. They declare the same targets, so SwiftPM refuses to
resolve them together. Next to AetherEngine, your own line has to name the package your engine version uses.
Up to 7.87.0 that is FFmpegBuild, every later release uses this one.

The ZIPs hang on the [FFmpegBuild release](https://github.com/superuser404notfound/FFmpegBuild/releases/tag/4.5.0), and `Package.swift` holds their
checksums. This version was made from [`d9f4c5778`](https://github.com/superuser404notfound/FFmpegBuild/tree/d9f4c57787f3a1283a306ae31b60cbfaaffe26d6). `Scripts/publish-spm.sh`
over there writes everything in this repository, so please send issues and changes to FFmpegBuild.

FFmpeg is LGPL-2.1-or-later, built without GPL parts. The build script, patches and source versions are in
FFmpegBuild at that commit, `BUILD-INFO.txt` lists what went in, and `LICENSES` has the other licenses.
