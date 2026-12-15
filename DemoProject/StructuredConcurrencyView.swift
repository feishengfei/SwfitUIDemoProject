//
//  StructuredConcurrencyView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/15.
//

import SwiftUI

enum DurationError: Error {
    case tooLong
    case tooShort
}

struct StructuredConcurrencyView: View {
    var body: some View {
        Button(action: {
            Task {
                await doSomethingWithTaskGroup()
            }
        }) {
            Text("Do Something")
        }
        .padding()
    }
    
    func doSomethingWithTaskGroup() async {
        await withTaskGroup(of: Void.self) { group in
            for i in 1...5 {
                group.addTask {
                    if let result = try? await takesTooLong(delay: 10) {
                        print("Completed Task \(i) = \(result)")
                    }
                }
            }
        }
    }
    
    func doSomething() async {
        print("Start \(Date())")
        
        do {
            async let errResult = takesTooLong(delay: 25)
            let r = try await errResult
            print("errResult: \(r)")
        } catch DurationError.tooShort {
            print("Error: Duration too short")
        } catch DurationError.tooLong {
            print("Error: Duration too long")
        } catch {
            print("Unknown error")
        }
        print("After async-let \(Date())")
        print("End \(Date())")
    }
    
    func takesTooLong(delay: UInt32) async throws -> Date{
        
        if delay < 5 {
            throw DurationError.tooShort
        } else if delay > 20 {
            throw DurationError.tooLong
        }
        
        
        //sleep(delay)
        try? await Task.sleep(nanoseconds: 5_000_000_000)
        print("Async task completed at \(Date())")
        return Date()
    }
}

#Preview {
    StructuredConcurrencyView()
}
