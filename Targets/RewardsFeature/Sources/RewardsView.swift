//
//  RewardsView.swift
//  tuistdemo
//
//  Created by fleon  on 3/8/26.
//

import SwiftUI

public struct RewardsView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "creditcard.rewards.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            Text("¡Bienvenido a Rewards!")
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
