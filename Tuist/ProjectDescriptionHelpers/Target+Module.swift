//
//  Target+Module.swift
//  tuistdemo
//
//  Created by fleon  on 31/7/26.
//


import ProjectDescription

public extension Target {
    static var defaultSettings: Settings {
        .settings(base: [
            /// 👇 Desactiva la búsqueda de cabeceras Objective-C en módulos de Swift puro/
            "DEFINES_MODULE": "NO",
            
            /// 👇 Evita que scripts de terceros lean o modifiquen archivos fuera de la carpeta del proyecto por temas de seguridad/
            "ENABLE_USER_SCRIPT_SANDBOXING": "YES",
            
            /// 👇 Genera autocompletado tipado para String Catalogs (.xcstrings) como Text(.welcomeTitle)/
            "LOCALIZED_STRING_CATALOG_GENERATE_SYMBOLS": "YES",
            
            /// 👇 Genera autocompletado tipado para imágenes y colores (.xcassets) (ej. Image(.logo) o Color(.primaryBlue))/
            "ASSETCATALOG_COMPILER_GENERATE_ASSET_SYMBOLS": "YES",
            
            /// 👇 Sincroniza la versión del proyecto con la versión instalada de Xcode
            "OTHER_LIBTOOLFLAGS": "-no_warning_for_no_symbols",
            
            /// 👇 Permite el uso de @testable import en los targets de pruebas/
            "ENABLE_TESTABILITY": "YES"
        ])
    }

    /// 👇 Genera tanto el target del módulo de producción como su target de Unit Tests asociado.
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
            resources: ["Targets/\(name)/Resources/**"], /// 👈 Agrega Resources
            dependencies: dependencies,
            settings: defaultSettings
        )

        /// 👇 Targets de Pruebas Unitarias
        let testTarget = Target.target(
            name: "\(name)Tests",
            destinations: destinations,
            product: .unitTests,
            bundleId: "\(bundleIdPrefix).\(name.lowercased()).tests",
            infoPlist: .default,
            sources: ["Targets/\(name)/Tests/**"],
            dependencies: [.target(name: name)] + testDependencies /// 👈 los test reciben Mocks y Dependencias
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
            ///Lee el Bundle ID dinámico del .xcconfig
            bundleId: "$(PRODUCT_BUNDLE_IDENTIFIER).\(moduleName.lowercased())",
            deploymentTargets: deploymentTarget,
            infoPlist: .extendingDefault(with: [
                /// 👈 Nombre dinámico de la app y Muestra el nombre específico del módulo en el icono
                "CFBundleDisplayName": "\(moduleName) Example",
                "BASE_URL": "$(BASE_URL)", /// 👈 Inyecta la variable del .xcconfig al Info.plist del Example
                "UILaunchScreen": [:]
            ]),
            sources: ["Targets/\(moduleName)/Example/Sources/**"],
            resources: ["Targets/\(moduleName)/Resources/**"], /// 👈 Agregamos Resources/
            dependencies: [.target(name: moduleName)] + dependencies,
            settings: .settings(
                base: defaultSettings.base,
                configurations: [.dev, .qa, .prod] /// 👈 Asocia los 3 entornos compartidos al Example App/
            )
        )
    }

    /// 👇 target de tipo App con la configuración estándar del equipo.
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
                "CFBundleDisplayName": "$(APP_NAME)", /// 👈 Nombre visible de la App según el entorno/
                "BASE_URL": "$(BASE_URL)", /// 👈 URL Base dinámica/
                "UIBackgroundModes": ["remote-notification"], /// // Background Push Background Push
                "UILaunchScreen": [:]
            ]),
            sources: ["Targets/\(name)/Sources/**"],
            resources: ["Targets/\(name)/Resources/**"], /// 👈 Agregamos Resources
            /// 👇 RUTA AL ARCHIVO CAPABILITIES
            entitlements: .file(path: .relativeToRoot("Targets/\(name)/\(name).entitlements")),
            dependencies: dependencies,
            settings: .settings(
                base: defaultSettings.base.merging([
                    /// 👇 Lee la variable personalizada sobre el icono de la App/
                    "ASSETCATALOG_COMPILER_APPICON_NAME": "$(APP_ICON_NAME)"
                ]) { $1 },
                configurations: [.dev, .qa, .prod] /// 👈 Asocia los 3 entornos al target App/
            )
        )
    }

    /// 👇 Genera un target para compartir Mocks y Fakes entre Tests, previews y Ejemplo sin contaminar Producción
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
            dependencies: [
                .target(name: moduleName) /// 👈 Conoce los protocolos del módulo principal
            ] + dependencies,
            settings: defaultSettings
        )
    }
}
