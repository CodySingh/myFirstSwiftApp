//
//  ContentView.swift
//  Habitual
//
//  Created by Arjan Singh on 6/2/26.
//

import SwiftUI

struct ContentView: View {
    
    var activities = ["Archery", "Baseball",
                      "Bowling",
                      "Boxing",
                      "Basketball",
                      "Cricket", "Curling",
                      "Fencing",
                      "Golf", "Hiking",
                      "Lacrosse", "Rugby",
                      "Squash" ]
    
    var colors: [Color] = [.blue, .cyan, .green, .orange, .pink, .purple, .yellow, .indigo, .gray, .purple]
    
    @State private var selected = "Baseball"
    
    @State private var id = 1
    
    var body: some View {
        VStack {
            Text("Why not try ...")
                .font(.largeTitle.bold())
            
            Spacer()
            
            VStack {
                Circle()
                    .fill(colors.randomElement() ?? .blue)
                    .padding()
                    .overlay(
                        Image(systemName:
                            "figure.\(selected.lowercased())")
                            .font(.system(size: 144))
                            .foregroundColor(.white)
                    )
                
                Text(selected)
                    .font(.title)
                
            }
            
            Spacer()
            Button("try again") {
                withAnimation (.easeInOut(duration: 0.5)) {
                    selected = activities.randomElement() ?? "Baseball"
                    id += 1
                    
                }
            }
            .buttonStyle(.borderedProminent)

        }
    }
}

#Preview {
    ContentView()
}
