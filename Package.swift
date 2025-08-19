// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BackportDate",
    products: [
        .library(
            name: "BackportDate",
            targets: ["BackportDate"]),
    ],
    targets: [
        .target(
            name: "BackportDate"),
        .testTarget(
            name: "BackportDateTests",
            dependencies: ["BackportDate"]
        ),
    ]
)
