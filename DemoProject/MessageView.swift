//
//  MessageView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI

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
