//
//  RotatableCircleView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

struct RotatableCircleView: View {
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
        isRotated ? .zero : Angle(degrees: 360)
    }
    
    var angularGradient: AngularGradient {
        return AngularGradient.init(gradient: Gradient(colors: colorRing), center: .center, angle: .degrees(360))
    }
    var body: some View {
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
}

#Preview {
    RotatableCircleView()
}
