//
//  TitleView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI
import TipKit

/// This is the title view of the app which
/// displays a title, a subtitle, which randomly changes on tap
/// and we have colorful disc which rotates on tap and that is amazing
struct TitleView: View {
    
    @State private var subtitle: LocalizedStringKey = "Exploring iOS Programming"
    
    private var greetingsTip = GreetingsTip()
    
    var body: some View {
        HStack {
            
            GreetingTextView(subtitleKey: $subtitle)
                .popoverTip(greetingsTip)
            
            Spacer()
            
            RotatableCircleView()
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
