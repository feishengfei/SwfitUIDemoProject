//
//  GreetingView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/15.
//

import SwiftUI

struct GreetingView: View {
    var body: some View {
        ZStack {
            
            LinearGradient(colors: [.cyan.opacity(0.7), .blue, .white.opacity(0.4)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                
                Spacer()
                
                Text("Greeting!")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding()
                    .foregroundStyle(Color.purple)
                    .background(Color.orange)
                    .cornerRadius(20.0)
                    .shadow(color: Color.orange, radius: 10, x: 5.0, y:5.0)
                    .padding()
                
                Spacer()
                
            }
            .padding()
        }
    }
}

#Preview {
    GreetingView()
}
