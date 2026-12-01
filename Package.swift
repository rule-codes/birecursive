// swift-tools-version: 6.4
import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "birecursive",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Birecursive Macro", targets: ["Birecursive Macro"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/algebra", branch: "main"),
        .package(url: "https://github.com/rule-codes/functor", branch: "main"),
        .package(url: "https://github.com/rule-codes/corecursive", branch: "main"),
        .package(url: "https://github.com/rule-codes/recursive", branch: "main"),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "604.0.0"..<"605.0.0"),
    ],
    targets: [
        .target(
            name: "Birecursive Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax")
            ]
        ),
        .macro(
            name: "Birecursive Macro Plugin",
            dependencies: [
                .product(name: "Type Algebra Syntax", package: "algebra"),
                .target(name: "Birecursive Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Birecursive Macro",
            dependencies: [
                .product(name: "Corecursive Macro", package: "corecursive"),
                .product(name: "Recursive Macro", package: "recursive"),
                .product(name: "Functor Base Macro", package: "functor"),
                .target(name: "Birecursive Macro Plugin"),
            ]
        ),
        .testTarget(
            name: "Birecursive Macro Tests",
            dependencies: [.target(name: "Birecursive Macro")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
