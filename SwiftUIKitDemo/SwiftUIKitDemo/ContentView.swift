//
//  ContentView.swift
//  SwiftUIKitDemo
//
//  Created by bo.liu on 2025/9/19.
//

import SwiftUI
import SwiftUIKit

struct ContentView: View {
    var body: some View {
        ZStack {
            Text("Blurred Background")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .blurredBackground(style: .light)
                .padding()
        }
        .background(.blue.opacity(0.9))
    }
}

#Preview {
    ContentView()
}
