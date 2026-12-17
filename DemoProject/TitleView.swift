//
//  TitleView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

/// This is the title view of the app which
/// displays a title, a subtitle, which randomly changes on tap
/// and we have colorful disc which rotates on tap and that is amazing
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
    
    @State private var subtitleKey: LocalizedStringKey = "Exploring iOS Programming"
    let subtitles: [LocalizedStringKey] = [
        "Exploring iOS Programming",
        "Learning how to bake",
        "Programming recipes",
        "A quest for knowledge",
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
                Text(subtitleKey)
                    .font(.headline)
                    .fontWeight(.thin)
            }
            .onTapGesture {
                withAnimation {
                    // change subtitle
                    let candidates = subtitles.filter {$0 != subtitleKey}
                    
                    guard let newKey = candidates.randomElement() else {
                        return
                    }
                    subtitleKey = newKey
                }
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
