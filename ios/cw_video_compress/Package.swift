// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "cw_video_compress",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "cw-video-compress", targets: ["cw_video_compress"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "cw_video_compress",
            dependencies: [],
            resources: [
                .process("PrivacyInfo.xcprivacy"),
            ]
        )
    ]
)
