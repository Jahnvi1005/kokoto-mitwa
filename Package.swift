// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "kokoro-mitwa",
  platforms: [
    .iOS(.v18), .macOS(.v15)
  ],
  products: [
    .library(
      name: "KokoroMitwa",
      type: .dynamic,
      targets: ["KokoroMitwa"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/ml-explore/mlx-swift", from: "0.30.6"),
    .package(url: "https://github.com/mitwaia/misaki-mitwa", branch: "main"),
    .package(url: "https://github.com/mitwaia/Utils-Mitwa", from: "0.0.6")
  ],
  targets: [
    .target(
      name: "KokoroMitwa",
      dependencies: [
        .product(name: "MLX", package: "mlx-swift"),
        .product(name: "MLXNN", package: "mlx-swift"),
        .product(name: "MLXRandom", package: "mlx-swift"),
        .product(name: "MLXFFT", package: "mlx-swift"),
        .product(name: "MisakiMitwa", package: "misaki-mitwa"),
        .product(name: "MLXUtilsMitwa", package: "Utils-Mitwa")
      ],
      resources: [
       .copy("../../Resources/")
      ]
    ),
    .testTarget(
      name: "KokoroMitwaTests",
      dependencies: ["KokoroMitwa"]
    ),
  ]
)
