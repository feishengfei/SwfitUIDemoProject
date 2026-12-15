//
//  StructuredConcurrencyView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/15.
//

import SwiftUI

struct StructuredConcurrencyView: View {
    var body: some View {
        Button("do SomeThing") {
            doSomething()
        }
        .padding()
    }
    
    func doSomething() {
        print("Start \(Date())")
        takesTooLong()
        print("End \(Date())")
    }
    
    func takesTooLong() {
       sleep(5)
        print("Async task completed at \(Date())")
    }
}

#Preview {
    StructuredConcurrencyView()
}
