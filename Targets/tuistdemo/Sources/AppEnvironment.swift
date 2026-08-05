//
//  AppEnvironment.swift
//  tuistdemo
//
//  Created by fleon  on 3/8/26.
//

import Foundation


enum AppEnvironment {
    static var baseURL: String {
        guard let url = Bundle.main.infoDictionary?["BASE_URL"] as? String else {
            fatalError("❌ BASE_URL no encontrada en Info.plist")
        }
        return url
    }
    
    static var appName: String {
        guard let name = Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String else {
            return "TuistDemo"
        }
        return name
    }
}


