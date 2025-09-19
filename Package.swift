// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "SwiftUIKit",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SwiftUIKit", targets: ["SwiftUIKit"]),
    ],
    targets: [
        .target(name: "SwiftUIKit", dependencies: [])
    ]
)
