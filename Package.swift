
 // swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "GreenhouseClimate",
    products: [
        .library(
            name: "GreenhouseClimate",
            targets: ["GreenhouseClimate"]
        )
    ],
    targets: [
        .target(
            name: "GreenhouseClimate"
        ),
        .testTarget(
            name: "GreenhouseClimateTests",
            dependencies: ["GreenhouseClimate"]
        )
    ]
)
