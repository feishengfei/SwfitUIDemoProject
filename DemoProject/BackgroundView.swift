//
//  BackgroundView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

/// This is the background view which contains a linear gradient.
struct BackgroundView: View {
    var body: some View {
        LinearGradient(colors: [.myBlue1, .myBlue2], startPoint: .topLeading, endPoint: .bottomTrailing)
            .opacity(0.5)
            .ignoresSafeArea()

    }
}

#Preview {
    BackgroundView()
}
