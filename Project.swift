import ProjectDescription

let project = Project(
    name: "FlakyDemo",
    targets: [
        .target(
            name: "Gallery",
            destinations: .macOS,
            product: .framework,
            bundleId: "dev.tuist.flakydemo.Gallery",
            deploymentTargets: .macOS("14.0"),
            sources: ["Gallery/Sources/**"]
        ),
        .target(
            name: "GalleryTests",
            destinations: .macOS,
            product: .unitTests,
            bundleId: "dev.tuist.flakydemo.GalleryTests",
            deploymentTargets: .macOS("14.0"),
            sources: ["Gallery/Tests/**"],
            dependencies: [.target(name: "Gallery")]
        ),
    ]
)
