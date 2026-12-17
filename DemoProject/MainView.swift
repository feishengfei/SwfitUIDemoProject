//
//  MainView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

// Portrait = Compact width, regular height
// Landscape = Compact height, regular width

struct MainView: View {
    @Environment(\.horizontalSizeClass) private var hClass
    @Environment(\.verticalSizeClass) private var vClass

    var body: some View {
        if hClass == .compact && vClass == .regular {
            GreetingView()
        } else {
            LandscapeGreetingView()
        }
    }
}

#Preview {
    MainView()
}
