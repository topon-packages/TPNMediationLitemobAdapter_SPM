// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationLitemobAdapter",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "TPNMediationLitemobAdapter",
            targets: ["TPNMediationLitemobAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.85"),
        .package(url: "https://hub.litemob.com/heying/litemobad-spm.git", exact: "1.9.8")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkLitemobAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkLitemobAdapter/120204.2.0/AnyThinkLitemobAdapter-120204.2.0.zip",
            checksum: "d635a1043c1fc23cc4e1025e8880870c6b97ee86b082582886aad019d00fb2e1"
        ),
        .target(
            name: "TPNMediationLitemobAdapterTarget",
            dependencies: [
                "AnyThinkLitemobAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "LitemobAd", package: "litemobad-spm")
            ],
            path: "Sources/TPNMediationLitemobAdapterTarget"
        )
    ]
)
