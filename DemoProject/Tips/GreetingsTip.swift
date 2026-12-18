//
//  GreetingsTip.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/18.
//

import Foundation
import TipKit

struct GreetingsTip: Tip {
    var title: Text {
        Text("Click on text and disc")
    }
    
    var message: Text? {
        Text("Text will be randomly generated and ovserve nice animations!")
    }
    
    var image: Image? {
        Image(systemName: "hand.tap.fill")
    }
    
    
}
