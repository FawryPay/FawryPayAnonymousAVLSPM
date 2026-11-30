// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "FawryPayAnonymousAVL",
    platforms: [.iOS(.v15)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "FawryPayAnonymousAVL",
            targets: ["FawryPayAnonymousAVL"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.10.2"),
        .package(url: "https://github.com/hackiftekhar/IQKeyboardManager.git", from: "6.5.16"),
    ],
    targets: [
         //Targets are the basic building blocks of a package, defining a module or a test suite.
         //Targets can depend on other targets in this package and products from dependencies.
        .binaryTarget(name: "FawryPaySDK", path: "./Sources/FawryPaySDK.xcframework"),
        .target(
            name: "FawryPayAnonymousAVL",
            dependencies: [
                "FawryPaySDK",
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "IQKeyboardManagerSwift", package: "IQKeyboardManager"),
              ],
        ),
    ],
)
