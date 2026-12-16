//
//  TitleView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

struct TitleView: View {
    let lineWidth = 15.0
    let diameter = 70.0
    let colorRing: [Color] = [
        .pink,
        .purple,
        .blue,
        .orange,
        .red,
        .yellow,
    ]
    
    @State private var isRotated: Bool = false
    
    var angle: Angle {
        isRotated ? .zero : Angle(degrees: 90)
    }
    
    var angularGradient: AngularGradient {
        return AngularGradient.init(gradient: Gradient(colors: colorRing), center: .center, angle: .degrees(90))
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing:0) {
                Text("Greetings")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                Text("Exploring iOS Programming")
                    .font(.headline)
                    .fontWeight(.thin)
            }
            
            Spacer()
            
            Circle()
                .strokeBorder(angularGradient, lineWidth: lineWidth)
                .rotationEffect(angle)
                .frame(width: diameter, height: diameter)
                .onTapGesture {
                    withAnimation(Animation.spring()) {
                        isRotated.toggle()
                    }
                }
        }
        .padding()
    }
}

#Preview {
    VStack {
        TitleView()
        Spacer()
    }
    .padding()
}
