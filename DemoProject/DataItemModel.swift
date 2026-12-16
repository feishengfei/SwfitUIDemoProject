//
//  DataItemModel.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/16.
//

import SwiftUI      // Color

struct DataItemModel: Identifiable {
    let id = UUID()
    
    let text: String
    let color: Color
}
