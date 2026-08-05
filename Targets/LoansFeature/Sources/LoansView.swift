import SwiftUI
import FHKInjections

public struct LoansView: View {
    
    var api: AppEnvironment {
        inject.tuistEnvironment
    }
    
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Text(api.appName())
                .font(.largeTitle)
                .bold()
            
            Text("API Endpoint:")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(api.baseURL())
                .font(.footnote)
                .padding(8)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(8)
            
            Image(systemName: "dollarsign")
                .font(.system(size: 60))
                .foregroundColor(LoansFeatureAsset.loansBrandColor.swiftUIColor)
            
            Text("loans_welcome_title", bundle: .module)
                .font(.title)
                .bold()
            Text("Esta vista corre aislada en su propia Micro-App 🚀")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
    }
}
