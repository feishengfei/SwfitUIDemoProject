//
//  VerticalTitleView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

struct VerticalTitleView: View {
       @State private var subtitle: LocalizedStringKey = "Exploring iOS Programming"
    var body: some View {
        VStack(alignment: .leading ) {
            GreetingTextView(subtitleKey: $subtitle)
            RotatableCircleView()
            Spacer()
        }
        .padding(.vertical)
    }
}

#Preview {
    VerticalTitleView()
}
