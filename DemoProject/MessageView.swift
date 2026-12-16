//
//  MessageView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

struct MessageView: View {
    
    let messages: [DataItemModel] = [
        .init(text: "Hello there!", color: .green),
        .init(text: "Welcome to Swift Programming", color: .gray),
        .init(text: "Are you ready to,", color: .yellow),
        .init(text: "start exploring?", color: .red),
        .init(text: "Boom", color: .purple),
        .init(text: "soso", color: .blue)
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
