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
                "RBKYCVideoCallDomain"
            ],
            path: "Sources/Data/VideoCall"),

        // VideoCall Domain Layer
        .target(
            name: "RBKYCVideoCallDomain",
            dependencies: [],
            path: "Sources/Domain/VideoCall"),

        // VideoCall Presentation Layer
        .target(
            name: "RBKYCVideoCallPresentation",
            dependencies: [
                "RBKYCVideoCallDomain",
                "RBKYCVideoCallData",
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
            name: "Common",
            path: "../Common"
        )

    static let data: PackageDescription.Package.Dependency =
        .package(
            name: "Data",
            path: "../Data"
        )

    static let domain: PackageDescription.Package.Dependency =
        .package(
            name: "Domain",
            path: "../Domain"
        )

    static let networking: PackageDescription.Package.Dependency =
        .package(
            name: "Networking",
            path: "../Networking"
        )

    static let rbUIKit: PackageDescription.Package.Dependency =
        .package(
            name: "RBUIKit",
            path: "../RBUIKit"
        )
}
