import ProjectDescription

public extension Target {
    static var defaultSettings: Settings {
        .settings(base: [
            "DEFINES_MODULE": "NO",
            "ENABLE_USER_SCRIPT_SANDBOXING": "YES",
            "LOCALIZED_STRING_CATALOG_GENERATE_SYMBOLS": "YES",
            "ASSETCATALOG_COMPILER_GENERATE_ASSET_SYMBOLS": "YES",
            "OTHER_LIBTOOLFLAGS": "-no_warning_for_no_symbols",
            "ENABLE_TESTABILITY": "YES"
        ])
    }

    static func module(
        name: String,
        destinations: Destinations = .iOS,
        product: Product = .staticFramework,
        bundleIdPrefix: String = "com.tuistdemo",
        deploymentTarget: DeploymentTargets = .iOS("17.0"),
        dependencies: [TargetDependency] = [],
        testDependencies: [TargetDependency] = []
    ) -> [Target] {
        let mainTarget = Target.target(
            name: name,
            destinations: destinations,
            product: product,
            bundleId: "\(bundleIdPrefix).\(name.lowercased())",
            deploymentTargets: deploymentTarget,
            infoPlist: .default,
            sources: ["Targets/\(name)/Sources/**"],
            resources: ["Targets/\(name)/Resources/**"],
            dependencies: dependencies,
            settings: defaultSettings
        )

        let testTarget = Target.target(
            name: "\(name)Tests",
            destinations: destinations,
            product: .unitTests,
            bundleId: "\(bundleIdPrefix).\(name.lowercased()).tests",
            infoPlist: .default,
            sources: ["Targets/\(name)/Tests/**"],
            dependencies: [.target(name: name)] + testDependencies
        )

        return [mainTarget, testTarget]
    }

    static func moduleExample(
        for moduleName: String,
        deploymentTarget: DeploymentTargets = .iOS("17.0"),
        dependencies: [TargetDependency] = []
    ) -> Target {
        .target(
            name: "\(moduleName)Example",
            destinations: .iOS,
            product: .app,
            // Añade el sufijo del módulo al Bundle ID para que iOS la trate como una app independiente
            bundleId: "$(PRODUCT_BUNDLE_IDENTIFIER).\(moduleName.lowercased())",
            deploymentTargets: deploymentTarget,
            infoPlist: .extendingDefault(with: [
                // Muestra el nombre específico del módulo en el icono
                "CFBundleDisplayName": "\(moduleName) Example",
                "BASE_URL": "$(BASE_URL)",
                "UILaunchScreen": [:]
            ]),
            sources: ["Targets/\(moduleName)/Example/Sources/**"],
            resources: ["Targets/\(moduleName)/Resources/**"],
            dependencies: [.target(name: moduleName)] + dependencies,
            settings: .settings(
                base: defaultSettings.base,
                configurations: [.dev, .qa, .prod]
            )
        )
    }

    static func app(
        name: String,
        dependencies: [TargetDependency] = []
    ) -> Target {
        .target(
            name: name,
            destinations: .iOS,
            product: .app,
            bundleId: "$(PRODUCT_BUNDLE_IDENTIFIER)",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "$(APP_NAME)",
                "BASE_URL": "$(BASE_URL)",
                "UIBackgroundModes": ["remote-notification"],
                "UILaunchScreen": [:]
            ]),
            sources: ["Targets/\(name)/Sources/**"],
            resources: ["Targets/\(name)/Resources/**"],
            entitlements: .file(path: .relativeToRoot("Targets/\(name)/\(name).entitlements")),
            dependencies: dependencies,
            settings: .settings(
                base: defaultSettings.base.merging([
                    "ASSETCATALOG_COMPILER_APPICON_NAME": "$(APP_ICON_NAME)"
                ]) { $1 },
                configurations: [.dev, .qa, .prod]
            )
        )
    }

    static func moduleTesting(
        for moduleName: String,
        deploymentTarget: DeploymentTargets = .iOS("17.0"),
        dependencies: [TargetDependency] = []
    ) -> Target {
        .target(
            name: "\(moduleName)Testing",
            destinations: .iOS,
            product: .staticFramework,
            bundleId: "com.tuistdemo.\(moduleName.lowercased()).testing",
            deploymentTargets: deploymentTarget,
            infoPlist: .default,
            sources: ["Targets/\(moduleName)/Testing/Sources/**"],
            dependencies: [.target(name: moduleName)] + dependencies,
            settings: defaultSettings
        )
    }
}
