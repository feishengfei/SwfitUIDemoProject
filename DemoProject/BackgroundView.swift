//
//  BackgroundView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

/// This is the background view which contains a linear gradient.
/// A view that displays a translucent linear gradient as the background.
///
/// This view uses a diagonal gradient that blends two custom blue colors
/// (`myBlue1` and `myBlue2`). The gradient is rendered at 50 % opacity
/// so that any content layered on top remains visible. It also ignores
/// safe‑area insets, allowing the gradient to extend under system UI
/// elements such as the notch or home indicator.
///
/// The view is intentionally lightweight and stateless; it does not
/// expose any properties or state. It can be used as a reusable
/// background component throughout the app.
///
/// Example usage:
/// ```swift
/// ZStack {
///     BackgroundView()
///     // Your foreground content here
/// }
/// ```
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
