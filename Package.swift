// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RevoProvaTecnica",
    platforms: [.iOS(.v15), .macOS(.v12)],
    targets: [
        .executableTarget(name: "GitHubScore"),
        .executableTarget(name: "ProductsStore"),
        .executableTarget(name: "MoviesStore"),
        .executableTarget(name: "PrimesNumbers"),
        .testTarget(name: "PrimesNumbersTests", dependencies: ["PrimesNumbers"]),
    ]
)
