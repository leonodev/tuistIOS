//
//  GiftView.swift
//  GiftFeature
//
//  Created on 3/8/26.
//

import SwiftUI

public struct GiftView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "gift.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            Text("¡Bienvenido a Gift!")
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
