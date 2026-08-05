

import SwiftUI
import LoansFeature
import LoansFeatureTesting

@main
struct LoansFeatureExampleApp: App {
    
    init() {
        do {
            try LoansAssembly.register()
        } catch {
            print(error)
        }
    }
    
    var body: some Scene {
        WindowGroup {
            LoansView()
        }
    }
}
