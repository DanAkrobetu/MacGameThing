//
//  ContentView.swift
//  MacGameThing
//
//  Created by Daniel Akrobetu on 3/23/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: "macbook.gen2")
                .imageScale(.large)
                .foregroundStyle(.tint)
                
            Text("M3 MacBook Air")
                .font(.title)
            
            Text("Temp: 80°C")
                .font(.caption)
            Text("CPU Load: 30%")
                .font(.caption)
            Text("GPU Load: 70%")
                .font(.caption)
            
            
            Text("Playing CyberPunk 2077")
                .font(.title)
            Text("Game not detected? Force game mode")
                .font(.caption)
            
            HStack {
                VStack(alignment: .leading) {
                    Text("Build 0.0.0 Beta branch")
                    Text("Made by MatrixMode42")
                        .font(.caption)
                        .foregroundStyle(.gray)
                }
                .padding()
                
                VStack(alignment: .trailing) {
                    Image(systemName: "gearshape.fill")
                }
                .padding()
                
                circleBar(percentage: 0.1)
            }
        
            
        }
        .padding(30)
        
    }
}

#Preview {
    ContentView()
}
