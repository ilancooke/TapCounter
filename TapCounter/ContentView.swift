//
//  ContentView.swift
//  TapCounter
//
//  Created by ilan on 3/9/26.
//

import SwiftUI

struct ContentView: View {

    @State private var score = 0

    var body: some View {
        VStack(spacing: 60) {

            Text("Score: \(score)")
                .font(.system(size: 60, weight: .bold))
                .contentTransition(.numericText())
                .animation(.easeInOut, value: score)

            Button("Tap Me") {
                score += 1
            }
            .font(.title)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)

            Button("Reset") {
                score = 0
            }
            .font(.headline)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(Color.gray.opacity(0.2))
            .foregroundColor(.primary)
            .cornerRadius(10)

        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                colors: [Color.blue.opacity(0.2), Color.cyan.opacity(0.15)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

#Preview {
    ContentView()
}
