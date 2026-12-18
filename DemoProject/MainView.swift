//
//  MainView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

// for iPhone
// Portrait = Compact width, regular height
// Landscape = Compact height, regular width

// for iPad
// Portrait|Landscape = regular width, regular height

struct MainView: View {
    @Environment(\.horizontalSizeClass) private var hClass
    @Environment(\.verticalSizeClass) private var vClass
    
    var isPortraitPhone: Bool {
        hClass == .compact && vClass == .regular
    }
    
    var isPad: Bool {
        hClass == .regular && vClass == .regular
    }
    
    @Binding var language: String
    @Binding var layoutDirectionString: String

    var body: some View {
        if isPortraitPhone || isPad {
            NavigationStack {
                GreetingView()
                    .toolbar(content: {
                        ToolbarItem(placement: .topBarTrailing) {
                            LanguageOptionTapView(language: $language, layoutDirectionString: $layoutDirectionString)
                        }
                    })
            }
        } else {
            NavigationStack {
                LandscapeGreetingView()
                    .toolbar(content: {
                        ToolbarItem(placement: .topBarTrailing) {
                            LanguageOptionTapView(language: $language, layoutDirectionString: $layoutDirectionString)
                        }
                    })
            }
        }
    }
}

#Preview {
    MainView(
        language: .constant("en"),
        layoutDirectionString: .constant(LEFT_TO_RIGHT))
}
