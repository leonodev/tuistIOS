import ProjectDescription

public extension Project {
    static func makeApp(
        name: String,
        packages: [Package] = [],
        targets: [[Target]],
        schemes: [Scheme] = []
    ) -> Project {
        return Project(
            name: name,
            options: .options(
                automaticSchemesOptions: .disabled // 👈 Desactiva los esquemas automáticos genéricos
            ),
            packages: packages,
            settings: .settings(
                base: [
                    "DEFINES_MODULE": "NO",
                    "ENABLE_USER_SCRIPT_SANDBOXING": "YES",
                    "LOCALIZED_STRING_CATALOG_GENERATE_SYMBOLS": "YES",
                    "ASSETCATALOG_COMPILER_GENERATE_ASSET_SYMBOLS": "YES",
                    "LAST_UPGRADE_CHECK": "2650"
                ],
                configurations: [.dev, .qa, .prod],
                defaultConfiguration: "Dev" // 👈 Indica a xcodebuild la configuración base por defecto
            ),
            targets: targets.flatMap { $0 },
            schemes: schemes
        )
    }
}
