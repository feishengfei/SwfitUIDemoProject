//
//  LandscapeGreetingView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

struct LandscapeGreetingView: View {
    var body: some View {
        ZStack{
            BackgroundView()
            
            HStack {
                VerticalTitleView()
                Spacer()
                MessageView()
            }
            .padding()
        }
    }
}

#Preview {
    LandscapeGreetingView()
}
