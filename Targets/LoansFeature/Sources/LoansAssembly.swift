//
//  LoansAssembly.swift
//  tuistdemo
//
//  Created by fleon  on 4/8/26.
//

import FHKInjections

public class LoansAssembly {
    
    @MainActor
    public static func register() throws {
        inject.register(AppEnvironment.self,
                        standard: { .live },
                        testing: { .test }
                        )
    }
}


public extension DependenciesInjection {
    var tuistEnvironment: AppEnvironment {
        get { get(AppEnvironment.self) }
        set { set(newValue, for: AppEnvironment.self) }
    }
}
