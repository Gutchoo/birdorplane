// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "BirdOrPlane",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "BirdOrPlane",
            targets: ["BirdOrPlane"]),
    ],
    dependencies: [
        .package(url: "https://github.com/supabase-community/supabase-swift.git", from: "2.0.0")
    ],
    targets: [
        .target(
            name: "BirdOrPlane",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift"),
                .product(name: "Auth", package: "supabase-swift"),
                .product(name: "Functions", package: "supabase-swift"),
                .product(name: "PostgREST", package: "supabase-swift"),
                .product(name: "Realtime", package: "supabase-swift"),
                .product(name: "Storage", package: "supabase-swift")
            ]),
    ]
)