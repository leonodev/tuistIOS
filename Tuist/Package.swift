// swift-tools-version: 5.9
import PackageDescription

#if TUIST
import ProjectDescription
import ProjectDescriptionHelpers

let packageSettings = PackageSettings(
    productTypes: [:],
    /// 👇 Al asignar baseSettings Tuist generará los proyectos de todas las dependencias SPM con las configuraciones Dev, QA y Prod, ya que los FHK solo tiene Debug y Release
    baseSettings: .settings(
        configurations: [
            .dev,
            .qa,
            .prod
        ]
    )
)
#endif

let package = Package(
    name: "TuistDemoDependencies",
    dependencies: [
        .package(url: "https://github.com/leonodev/fintechKids-modulo-utils-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-domain-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-designsystem-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-injections-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-core-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-storage-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-firebase-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-supabase-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-authentication-ios.git", branch: "main"),
        .package(url: "https://github.com/leonodev/fintechKids-modulo-config-ios.git", branch: "main")
    ]
)
