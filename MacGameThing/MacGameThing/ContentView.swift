//
//  ContentView.swift
//  MacGameThing
//
//  Created by Daniel Akrobetu on 3/23/26.
//

import SwiftUI

struct sysInfo: View {
    var body: some View {
        Image(systemName: "macbook.gen2")
            .imageScale(.large)
            .foregroundStyle(.tint)
            
        Text("M3 MacBook Air")
            .font(.title)
    }
}



struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading) {
            sysInfo()
            
            Text("Temp: 80°C")
                .font(.caption)
            Text("CPU Load: 30%")
                .font(.caption)
            Text("GPU Load: 70%")
                .font(.caption)
            
            HStack {
                circleBar(percentage: 0.2, label: "CPU")
                circleBar(percentage: 0.9, label: "GPU")
                circleBar(percentage: 0.75, label: "RAM")
            }
            
           
        
            
        }
        .padding(30)
        
    }
}

#Preview {
    ContentView()
}
