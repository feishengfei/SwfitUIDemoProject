//
//  MessageView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

/// A SwiftUI view that displays a list of messages, each styled with a specific color.
///
/// The `MessageView` contains an array of `DataItemModel` instances, each representing
/// a piece of text and its associated color. The view renders these messages in a vertical stack,
/// preserving left alignment. Each message is rendered using the `TextView` component
/// (or a custom view) which applies the provided color to the text.
///
/// Example usage:
/// ```swift
/// MessageView()
/// ```
///
/// This view is primarily used for demo or instructional purposes, showcasing how
/// multiple styled messages can be displayed in a simple, reusable component.
struct MessageView: View {
    
    let messages: [DataItemModel] = [
        .init(text: "Hello there!", color: Color("myGreen")),
        .init(text: "Welcome to Swift Programming", color: Color("myGray")),
        .init(text: "Are you ready to,", color: Color("myYellow")),
        .init(text: "start exploring?", color: Color("myRed")),
        .init(text: "Boom", color: Color("myPurple")),
        .init(text: "soso", color: Color("myBlue1"))
    ]
    
    var body: some View {
        VStack(alignment: .leading) {
            ForEach(messages) { dataItem in
                // Text(dataItem.text).poppedText(dataItem.color)
                TextView(text: dataItem.text, color: dataItem.color)
            }
        }
    }
}

#Preview {
    MessageView()
}
