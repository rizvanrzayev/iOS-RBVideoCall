// swift-tools-version: 5.8
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "RBKYC",
    platforms: [.iOS(.v15)],
    products: [
        // VideoCall Products
        .library(
            name: "RBKYCVideoCallData",
            targets: ["RBKYCVideoCallData"]),
        .library(
            name: "RBKYCVideoCallDomain",
            targets: ["RBKYCVideoCallDomain"]),
        .library(
            name: "RBKYCVideoCallPresentation",
            targets: ["RBKYCVideoCallPresentation"]),
        .library(
            name: "RBKYCVideoCall",
            targets: ["RBKYCVideoCall"]),
    ],
    dependencies: [
        .common,
        .data,
        .domain,
        .networking,
        .rbUIKit,
        .package(url: "https://github.com/jitsi/jitsi-meet-ios-sdk-releases.git", exact: "11.6.3"),
    ],
    targets: [
        // VideoCall Data Layer
        .target(
            name: "RBKYCVideoCallData",
            dependencies: [
                "RBKYCVideoCallDomain",
                .product(name: "Common", package: "iOS-RBCommon"),
                .product(name: "Data", package: "iOS-RBData"),
                .product(name: "Networking", package: "iOS-RBNetworking"),
            ],
            path: "Sources/Data/VideoCall"),

        // VideoCall Domain Layer
        .target(
            name: "RBKYCVideoCallDomain",
            dependencies: [
                .product(name: "Common", package: "iOS-RBCommon"),
                .product(name: "Domain", package: "iOS-RBDomain"),
            ],
            path: "Sources/Domain/VideoCall"),

        // VideoCall Presentation Layer
        .target(
            name: "RBKYCVideoCallPresentation",
            dependencies: [
                "RBKYCVideoCallDomain",
                "RBKYCVideoCallData",
                .product(name: "Components", package: "iOS-RBUIKit"),
                .product(name: "JitsiMeetSDK", package: "jitsi-meet-ios-sdk-releases"),
            ],
            path: "Sources/Presentation/VideoCall"),
        // VideoCall
        .target(
            name: "RBKYCVideoCall",
            dependencies: [
                "RBKYCVideoCallPresentation",
                "RBKYCVideoCallDomain",
                "RBKYCVideoCallData",
            ],
            path: "Sources/Features",
            sources: [
                "VideoCall"
            ]
        ),

        // Test Target
        .testTarget(
            name: "RBKYCTests",
            dependencies: [
                "RBKYCVideoCallData",
                "RBKYCVideoCallDomain",
                "RBKYCVideoCallPresentation",
            ]),
    ]
)
extension PackageDescription.Package.Dependency {
    static let common: PackageDescription.Package.Dependency =
        .package(
            url: "https://github.com/RabitaBank/iOS-RBCommon.git", branch: "master"
        )

    static let domain: PackageDescription.Package.Dependency =
        .package(
            url: "https://github.com/RabitaBank/iOS-RBDomain.git",
            branch: "master"
        )

    static let networking: PackageDescription.Package.Dependency =
        .package(
            url: "https://github.com/RabitaBank/iOS-RBNetworking.git",
            branch: "master"
        )

    static let data: PackageDescription.Package.Dependency =
        .package(
            url: "https://github.com/RabitaBank/iOS-RBData.git",
            branch: "master"
        )

    static let rbUIKit: PackageDescription.Package.Dependency =
        .package(
            url: "https://github.com/RabitaBank/iOS-RBUIKit.git",
            branch: "master"
        )
}
