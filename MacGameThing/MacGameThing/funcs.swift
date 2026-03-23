//
//  funcs.swift
//  MacGameThing
//
//  Created by Daniel Akrobetu on 3/23/26.
//

// Source - https://stackoverflow.com/a/50008492
// Posted by Ryan H, modified by community. See post 'Timeline' for change history
// Retrieved 2026-03-23, License - CC BY-SA 4.0

import SwiftUI

struct circleBar: View {
    let percentage: CGFloat
    
    var body: some View {
        let percentToPrint: Int = Int(percentage * 100)
        ZStack {
            Circle()
                .stroke(lineWidth: 20)
                .opacity(0.3)
                .scaleEffect(0.4)
            Circle()
                .trim(from: 0, to: percentage)
                .stroke(lineWidth: 20)
                .scaleEffect(0.4)
            Text("\(percentToPrint)%")
                .font(.title)
        }
        
    }
}
