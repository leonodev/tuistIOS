import ProjectDescription

public extension SettingsDictionary {
    static var releasePentestingSettings: SettingsDictionary {
        [
            "DEPLOYMENT_POSTPROCESSING": "YES",
            "STRIP_INSTALLED_PRODUCT": "YES",
            "COPY_PHASE_STRIP": "YES",
            "STRIP_STYLE": "non-global",
            "DEBUG_INFORMATION_FORMAT": "dwarf-with-dsym",
            "GCC_DYNAMIC_NO_PIC": "NO",
            "OTHER_CFLAGS": ["-fstack-protector-strong", "-fPIE"],
            "DEAD_CODE_STRIPPING": "YES",
            "ENABLE_BITCODE": "NO"
        ]
    }

    static var debugPentestingSettings: SettingsDictionary {
        [
            "DEPLOYMENT_POSTPROCESSING": "NO",
            "STRIP_INSTALLED_PRODUCT": "NO",
            "COPY_PHASE_STRIP": "NO",
            "DEBUG_INFORMATION_FORMAT": "dwarf"
        ]
    }
}

public extension Configuration {
    static var dev: Configuration {
        .debug(
            name: "Dev",
            settings: .debugPentestingSettings,
            xcconfig: .relativeToRoot("Configurations/Dev.xcconfig")
        )
    }

    static var qa: Configuration {
        .release(
            name: "QA",
            settings: .releasePentestingSettings,
            xcconfig: .relativeToRoot("Configurations/QA.xcconfig")
        )
    }

    static var prod: Configuration {
        .release(
            name: "Prod",
            settings: .releasePentestingSettings,
            xcconfig: .relativeToRoot("Configurations/Prod.xcconfig")
        )
    }
}

public extension Scheme {
    /// Schemes oficiales de la App principal
    static func makeAppSchemes(appName: String) -> [Scheme] {
        return ["Dev", "QA", "Prod"].map { env in
            .scheme(
                name: "\(appName)-\(env)",
                shared: true,
                buildAction: .buildAction(targets: [.target(appName)]),
                runAction: .runAction(
                    configuration: .configuration(env),
                    executable: .executable(.target(appName))
                ),
                archiveAction: .archiveAction(configuration: .configuration(env)),
                profileAction: .profileAction(
                    configuration: .configuration(env),
                    executable: .executable(.target(appName))
                ),
                analyzeAction: .analyzeAction(configuration: .configuration(env))
            )
        }
    }

    /// Schemes explícitos para los Targets Example (fuerza la configuración 'Dev' en todas las acciones)
    static func makeExampleSchemes(moduleNames: [String]) -> [Scheme] {
        return moduleNames.map { name in
            let targetName = "\(name)Example"
            return .scheme(
                name: targetName,
                shared: true,
                buildAction: .buildAction(targets: [.target(targetName)]),
                runAction: .runAction(
                    configuration: "Dev",
                    executable: .executable(.target(targetName))
                ),
                archiveAction: .archiveAction(configuration: "Dev"),
                profileAction: .profileAction(
                    configuration: "Dev",
                    executable: .executable(.target(targetName))
                ),
                analyzeAction: .analyzeAction(configuration: "Dev")
            )
        }
    }
}
