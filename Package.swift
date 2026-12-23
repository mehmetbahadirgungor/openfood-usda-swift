// swift-tools-version: 6.0
import PackageDescription

#if os(macOS)
let native = Target.binaryTarget(
    name: "OpenFoodUsdaNative",
    url: "https://github.com/mehmetbahadirgungor/openfood-sdk/releases/download/v0.1.0/OpenFoodUsdaNative-0.1.0.xcframework.zip",
    checksum: "911390327434361d051575b2d2b6fb122e9fdb6fbf66fa0e8094dd3b39bb4712"
)
#else
let native = Target.systemLibrary(name: "OpenFoodUsdaNative", pkgConfig: "openfood-swift-usda")
#endif

let package = Package(
    name: "openfood-usda-swift",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [.library(name: "OpenFoodUsda", targets: ["OpenFoodUsda"])],
    dependencies: [.package(url: "https://github.com/mehmetbahadirgungor/openfood-swift.git", from: "0.1.0")],
    targets: [
        native,
        .target(
            name: "OpenFoodUsda",
            dependencies: [
                "OpenFoodUsdaNative",
                .product(name: "OpenFood", package: "openfood-swift"),
            ]
        ),
    ]
)
