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
        var dict: [Int: Date] = [:]

        // ✅子任务会抛出错误，改用 withThrowingTaskGroup
        do {
            try await withThrowingTaskGroup(of: (Int, Date).self) { group in
                for i in 1...5 {
                    group.addTask {
                        // ✅异常向上抛给throwingTaskGroup，不要在addTask内部写do‑catch
                        return (i, try await takesTooLong(delay: 10))
                    }
                }

                // 逐个接收子任务返回结果，所有写dict操作都在当前任务上下文，无数据竞争
                for try await (idx, date) in group {
                    dict[idx] = date
                }
            }
            // ✅全部任务完成之后再打印结果，挪到for‑await‑in外面
            print("===== All task finished =====")
            for (k, v) in dict {
                print("task \(k): \(v)")
            }
            for (offset, pair) in dict.enumerated() {
                print("offset=\(offset), taskId=\(pair.0), date=\(pair.1)")
            }
        } catch {
            print("Task group catch error: \(error)")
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
        print("After async‑let \(Date())")
        print("End \(Date())")
    }

    func takesTooLong(delay: UInt32) async throws -> Date {
        if delay < 5 {
            throw DurationError.tooShort
        } else if delay > 20 {
            throw DurationError.tooLong
        }

        // ✅使用传入的delay参数换算纳秒；去掉 try?，异常向上抛出
        try await Task.sleep(nanoseconds: UInt64(delay) * 1_000_000_000)
        print("Async task completed at \(Date())")
        return Date()
    }
}

#Preview {
    StructuredConcurrencyView()
}
