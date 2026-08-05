//
//  AppEnvironment.swift
//  tuistdemo
//
//  Created by fleon  on 4/8/26.
//

import Foundation

public struct AppEnvironment: Sendable {
    public var baseURL: @Sendable() -> String = { "" }
    public var appName: @Sendable() -> String = { "" }
}

extension AppEnvironment {
    
    static var live: Self {
        var env = Self()
        
        env.baseURL = {
            guard let url = Bundle.main.infoDictionary?["BASE_URL"] as? String else {
                fatalError("❌ BASE_URL no encontrada en Info.plist")
            }
            return url
        }
        
        env.appName = {
            guard let name = Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String else {
                return "TuistDemo"
            }
            return name
        }
        
        return env
    }
    
    static var test: Self {
        Self()
    }
}
