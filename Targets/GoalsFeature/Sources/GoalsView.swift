//
//  GoalsView.swift
//  tuistdemo
//
//  Created by fleon  on 3/8/26.
//

import SwiftUI

public struct GoalsView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "flag.pattern.checkered")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            Text("¡Bienvenido a Goals!")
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
