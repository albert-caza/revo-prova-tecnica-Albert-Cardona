// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RevoProvaTecnica",
    platforms: [.iOS(.v15), .macOS(.v12)],
    targets: [
        .target(name: "GitHubScore"),
        .target(name: "ProductsStore"),
        .target(name: "MoviesStore"),
        .target(name: "PrimesNumbers"),
        .testTarget(name: "PrimesNumbersTests", dependencies: ["PrimesNumbers"]),
    ]
)
