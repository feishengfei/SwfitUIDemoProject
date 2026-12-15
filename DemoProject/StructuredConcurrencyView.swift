//
//  StructuredConcurrencyView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/15.
//

import SwiftUI

struct StructuredConcurrencyView: View {
    var body: some View {
        Button(action: {
            Task {
                await doSomething()
            }
        }) {
            Text("Do Something")
        }
        .padding()
    }
    
    func doSomething() async {
        print("Start \(Date())")
        await takesTooLong()
        print("End \(Date())")
    }
    
    func takesTooLong() async {
        //sleep(5)
        try? await Task.sleep(nanoseconds: 5_000_000_000)
        print("Async task completed at \(Date())")
    }
}

#Preview {
    StructuredConcurrencyView()
}
