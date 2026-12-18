//
//  GreetingTextView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

struct GreetingTextView: View {
    
    @Binding var subtitleKey: LocalizedStringKey
    
    let subtitles: [LocalizedStringKey] = [
        "Exploring iOS Programming",
        "Learning how to bake",
        "Programming recipes",
        "A quest for knowledge",
    ]
  
    var body: some View {
        VStack(alignment: .leading, spacing:0) {
            Text("Greetings")
                .font(.largeTitle)
                .fontWeight(.semibold)
            #if os(macOS)
            Text(subtitleKey)
                .font(.largeTitle)
                .bold()
            Text(verbatim: "MAC APP")
            #elseif os(iOS)
            Text(subtitleKey)
                .font(.headline)
                .fontWeight(.thin)
            Text(verbatim: "iOS APP")
            #endif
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
    }
}

#Preview {
    GreetingTextView(subtitleKey: .constant("Exploring iOS Programming"))
}
