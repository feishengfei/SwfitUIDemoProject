//
//  ContentView 2.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/12.
//
import SwiftUI

struct StateDemoView: View {
    /*
    ✅适用：仅当前视图+子视图使用；简单值类型 `Bool/String/Int`；必须标记 `private`。
    ⚠️生命周期：和视图绑定，视图销毁，状态跟着消失。
    `$变量名` 获取**绑定(Binding)**；不加`$`拿普通数值。
    */
    @State private var wifiEnabled = true
    @State private var userName = ""
    @State private var rotation: Double = 0
    
    var colors: [Color] = [.black, .red, .green, .blue]
    var colornames = ["Black", "Red", "Green", "Blue"]
    
    
    var body: some View {
        VStack {
            Spacer()
            TextField("Enter user name", text: $userName)
            
           
            Text(userName)
            
            Toggle(isOn: $wifiEnabled) {
                Text("Enable Wi-Fi")
            }
            
            Image(systemName: wifiEnabled ? "wifi" : "wifi.slash").resizable().aspectRatio(contentMode: .fit)
            Text("Hello, World!")
                .font(.largeTitle)
                .rotationEffect(.degrees(rotation))
            Slider(value: $rotation, in: 0...360, step: 0.1)
            
            Spacer()
        }
    }
}

#Preview() {
    StateDemoView()
}
