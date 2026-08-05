//
//  HomeView.swift
//  HomeFeature
//
//  Created by fleon  on 31/7/26.
//

import SwiftUI

public struct HomeView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "house.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            Text("¡Bienvenido a Home!")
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
