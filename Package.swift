// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "gym_api",
    platforms: [
        .macOS(.v13)
    ],
    dependencies: [
        // 💧 A server-side Swift web framework.
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
        // 🔵 Non-blocking, event-driven networking for Swift. Used for custom executors
        .package(url: "https://github.com/apple/swift-nio.git", from: "2.65.0"),
        // Database dependencies
        .package(url: "https://github.com/vapor/fluent.git", from: "4.13.0"),
        .package(url: "https://github.com/vapor/fluent-postgres-driver.git", from: "2.12.0"),
        // Other dependencies
        .package(url: "https://github.com/vsevolod-volkov/vapor-proxy.git", from: "0.7.2"),
    ],
    targets: [
        .executableTarget(
            name: "gym_api",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
                .product(name: "NIOCore", package: "swift-nio"),
                .product(name: "NIOPosix", package: "swift-nio"),
                // Database dependencies
                .product(name: "Fluent", package: "fluent"),
                .product(name: "FluentPostgresDriver", package: "fluent-postgres-driver"),
                // Other dependencies
                .product(name: "VaporProxy", package: "vapor-proxy"),
            ],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "gym_apiTests",
            dependencies: [
                .target(name: "gym_api"),
                .product(name: "VaporTesting", package: "vapor"),
            ],
            swiftSettings: swiftSettings
        ),
    ]
)

var swiftSettings: [SwiftSetting] {
    [
        .enableUpcomingFeature("ExistentialAny")
    ]
}
