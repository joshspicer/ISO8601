//
//  ContentView.swift
//  ISO8601 Watch App
//
//  Created by Josh Spicer on 8/2/25.
//

import SwiftUI

struct ContentView: View {
    @State private var currentTime = Date()
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "clock")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Text("ISO8601 UTC")
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text(formatISO8601UTC(date: currentTime))
                .font(.system(.body, design: .monospaced))
                .multilineTextAlignment(.center)
        }
        .padding()
        .onReceive(timer) { input in
            currentTime = input
        }
    }
    
    private func formatISO8601UTC(date: Date) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = TimeZone(abbreviation: "UTC")
        return formatter.string(from: date)
    }
}

#Preview {
    ContentView()
}
