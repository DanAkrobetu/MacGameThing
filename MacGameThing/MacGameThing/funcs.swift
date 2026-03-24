//
//  funcs.swift
//  MacGameThing
//
//  Created by Daniel Akrobetu on 3/23/26.
//


import SwiftUI

struct circleBar: View {
    let percentage: CGFloat
    let label: String
    
    var body: some View {
        let percentToPrint: Int = Int(percentage * 100)
        VStack {
            ZStack {
                Circle()
                    .stroke(lineWidth: 20)
                    .opacity(0.3)
                    .frame(width: 75, height: 75)
                Circle()
                    .trim(from: 0, to: percentage)
                    .stroke(lineWidth: 15)
                    .frame(width: 75, height: 75)
                
                if percentToPrint > 80 {
                    Circle()
                        .trim(from: 0, to: percentage)
                        .stroke(lineWidth: 15)
                        .frame(width: 75, height: 75)
                        .foregroundStyle(.red)
                } else if percentToPrint < 80 && percentToPrint > 60 {
                    Circle()
                        .trim(from: 0, to: percentage)
                        .stroke(lineWidth: 15)
                        .frame(width: 75, height: 75)
                        .foregroundStyle(.yellow)
                } else if percentToPrint <= 60 {
                    Circle()
                        .trim(from: 0, to: percentage)
                        .stroke(lineWidth: 15)
                        .frame(width: 75, height: 75)
                        .foregroundStyle(.green)
                }
                
                Text("\(percentToPrint)%")
                    .font(.title)
            }
            .padding(10)
            
            Text("\(label)")
                
        }
        .padding(20)
    }
}
