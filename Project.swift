//
//  Project.swift
//  tuistdemo
//
//  Created by fleon  on 31/7/26.
//

import ProjectDescription
import ProjectDescriptionHelpers

// MARK: - 1. Módulos
let homeTargets = Target.module(
    name: "HomeFeature",
    dependencies: [
        .external(name: "FHKDesignSystem"),
        .external(name: "FHKCore"),
        .external(name: "FHKDomain")
    ]
) + [Target.moduleExample(for: "HomeFeature")]

let rewardsTargets = Target.module(
    name: "RewardsFeature",
    dependencies: [
        .external(name: "FHKDesignSystem"),
        .external(name: "FHKCore"),
        .external(name: "FHKDomain")
    ]
) + [Target.moduleExample(for: "RewardsFeature")]

let goalsTargets = Target.module(
    name: "GoalsFeature",
    dependencies: [
        .external(name: "FHKDesignSystem"),
        .external(name: "FHKCore"),
        .external(name: "FHKDomain")
    ]
) + [Target.moduleExample(for: "GoalsFeature")]

let loansTargets = Target.module(
    name: "LoansFeature",
    dependencies: [
        .external(name: "FHKDesignSystem"),
        .external(name: "FHKCore"),
        .external(name: "FHKDomain"),
        .external(name: "FHKInjections")
    ],
    testDependencies: [.target(name: "LoansFeatureTesting")]
) + [
    Target.moduleTesting(for: "LoansFeature"),
    Target.moduleExample(for: "LoansFeature",
                         dependencies: [.target(name: "LoansFeatureTesting")])
]

let giftTargets = Target.module(
    name: "GiftFeature",
    dependencies: [
        .external(name: "FHKDesignSystem"),
        .external(name: "FHKCore"),
        .external(name: "FHKDomain")
    ]
) + [
    Target.moduleTesting(for: "GiftFeature"),
    Target.moduleExample(for: "GiftFeature",
                         dependencies: [.target(name: "GiftFeatureTesting")])
]

let appTargets = [
    Target.app(
        name: "tuistdemo",
        dependencies: [
            .target(name: "HomeFeature"),
            .target(name: "RewardsFeature"),
            .target(name: "GoalsFeature"),
            .target(name: "LoansFeature"),
            .target(name: "GiftFeature"),
            .external(name: "FHKConfig"),
            .external(name: "FHKAuth"),
            .external(name: "FHKFirebase")
        ]
    )
]

let modules = ["HomeFeature",
               "RewardsFeature",
               "GoalsFeature",
               "LoansFeature",
               "GiftFeature"]

// MARK: - 2. Definición de Proyecto
let project = Project.makeApp(
    name: "tuistdemo",
    packages: [],
    targets: [homeTargets, rewardsTargets, goalsTargets, loansTargets, giftTargets, appTargets],
    schemes: Scheme.makeAppSchemes(
        appName: "tuistdemo") + Scheme.makeExampleSchemes(moduleNames: modules)
)
