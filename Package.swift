// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "IDentityLivenessSDK",
    platforms: [
        .iOS("15.6")
    ],
    products: [
        .library(name: "IDentityLivenessSDK", targets: ["IDentityLivenessSDKTarget"]),
        .library(name: "IDentityLivenessModels", targets: ["IDentityLivenessModelsTarget"])
    ],
    targets: [
        // These targets link the binary frameworks and the external dependencies together.
        .target(
            name: "IDentityLivenessSDKTarget",
            dependencies: [
                "IDentityLivenessSDK",
                "SelfieCaptureLiveness"
            ],
            path: "Sources/IDentityLiveness"
        ),
        .target(
            name: "IDentityLivenessModelsTarget",
            dependencies: ["IDentityLivenessModels"],
            path: "Sources/IDentityLivenessModels"
        ),

        // --- Binary Targets (Liveness) ---
        .binaryTarget(name: "IDentityLivenessSDK", url: "https://github.com/idmission/ios-sdk-releases/releases/download/liveness-11.1.25.2.1/IDentityLivenessSDK.zip", checksum: "ed10e2e982e02fc7dc944288c965914f64ac9e373f9a11a257f9342916d8a0e6"),
        .binaryTarget(name: "SelfieCaptureLiveness", url: "https://github.com/idmission/ios-sdk-releases/releases/download/liveness-11.1.25.2.1/SelfieCaptureLiveness.zip", checksum: "5affbf65a6858b7d1f7935e593202105b12302fa12825dceee3aba82ddb7888e"),
        .binaryTarget(name: "IDentityLivenessModels", url: "https://github.com/idmission/ios-sdk-releases/releases/download/liveness-11.1.25.2.1/IDentityLivenessModels.zip", checksum: "8dec69e7c86020e7710eb3cc9d49903fae2f025f2d4fe6e217eb2cdf75225317")
    ]
)
