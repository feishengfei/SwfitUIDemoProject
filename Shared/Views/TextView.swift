//
//  TextView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

/// This is the text view in the app whose colors can change randomly after being tapped.
struct TextView: View {
    let text: LocalizedStringKey
    @State var color: Color
   
    let colors: [Color] = [
        .red,
        .green,
        .blue,
        .orange,
        .yellow,
        .purple,
        Color(red: 0.5, green: 0, blue: 0.5),
        Color(red: 0, green: 0.5, blue: 0.5),
        Color(red: 139/255, green: 207/255, blue: 240/255),
        Color(red: 1.0, green: 215/255, blue: 0),
    ]
    
    @Environment(\.horizontalSizeClass) private var hClass
    @Environment(\.verticalSizeClass) private var vClass
    
    var isPad: Bool {
        hClass == .regular && vClass == .regular
    }
    
    var font: Font {
        isPad ? .largeTitle : .body
    }

    
    var body: some View {
        Text(text)
            .font(font)
            .fontWeight(.semibold)
            .padding()
//            .foregroundStyle(.primary)
            .foregroundStyle(.white)
            .background(color.opacity(0.4))
            .cornerRadius(20)
            .shadow(color: color, radius: 5, x:10, y:10)
            .onTapGesture {
                withAnimation{
                    // Randomly change color
                    let candidates = colors.filter {$0 != color}
                    
                    guard let newColor = candidates.randomElement() else {
                        return
                    }
                    color = newColor
                }
            }
    }
}


#Preview {
    TextView(text: "Hello there!", color: .green)
}
