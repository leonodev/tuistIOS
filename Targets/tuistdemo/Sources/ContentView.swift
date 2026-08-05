import SwiftUI
import FHKDesignSystem
import FHKUtils
import HomeFeature
import RewardsFeature
import GoalsFeature
import LoansFeature
import GiftFeature

public struct ContentView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Text("¡Hola desde Tuist!")
                .font(.title)
            
            EnvironmentView
            
            TabView {
                HomeView()
                    .tabItem {
                        Label("Inicio", systemImage: "house")
                    }
                
                RewardsView()
                    .tabItem {
                        Label("Rewards", systemImage: "creditcard.rewards.fill")
                    }
                
                GoalsView()
                    .tabItem {
                        Label("Goals", systemImage: "flag.pattern.checkered")
                    }
                
                LoansView()
                    .tabItem {
                        Label("Goals", systemImage: "dollarsign")
                    }
                
                GiftView()
                    .tabItem {
                        Label("Gifts", systemImage: "gift.fill")
                    }
                
            }
        }
    }
    
    public var EnvironmentView: some View {
        VStack(spacing: 16) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Text(AppEnvironment.appName)
                .font(.largeTitle)
                .bold()
            
            Text("API Endpoint:")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(AppEnvironment.baseURL)
                .font(.footnote)
                .padding(8)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(8)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

