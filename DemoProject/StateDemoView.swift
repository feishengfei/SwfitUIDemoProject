//
//  ContentView 2.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/12.
//
import SwiftUI

/// A SwiftUI view demonstrating the use of state properties.
///
/// This view showcases several common SwiftUI state management techniques:
/// - `@State` is used for simple, value‑type properties that are only
///   relevant to the view hierarchy in which they appear. The state values
///   automatically trigger a view update when mutated.
/// - `@State` variables in this example include:
///   * `wifiEnabled`: a Boolean that controls the display of a Wi‑Fi icon
///     and is bound to a `Toggle`.
///   * `userName`: a string that captures user input via a `TextField`
///     and is displayed in real time.
///   * `rotation`: a double that animates the rotation of a title text
///     using `.animation` and is driven by a `Slider`.
///   * `colorIndex`: an integer that selects the foreground color of
///     the title from a predefined array; it is bound to a `Picker`.
///
/// The view layout consists of:
/// 1. A Wi‑Fi icon that switches between `wifi` and `wifi.slash`.
/// 2. A toggle to enable or disable Wi‑Fi.
/// 3. A text field for entering a user name, with live preview below it.
/// 4. A rotating title that changes color based on the picker selection.
/// 5. Controls (`Slider` and `Picker`) for manipulating rotation and color.
///
/// Because all state is local to the view, it is automatically de‑allocated
/// when the view disappears. This makes `@State` ideal for simple, transient
/// data that does not need to be shared outside the view hierarchy.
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
    @State private var colorIndex = 0
    
    
    var body: some View {
        VStack {
            Image(systemName: wifiEnabled ? "wifi" : "wifi.slash")
                .resizable()
                .aspectRatio(contentMode: .fit)
            Toggle(isOn: $wifiEnabled) {
                Text("Enable Wi-Fi")
            }
            Divider()
            
            TextField("Enter user name", text: $userName)
            Text(userName)
            Divider()

            Text("Hello, World!")
                .font(.largeTitle)
                .rotationEffect(.degrees(rotation))
                .animation(.easeInOut(duration:2))
                .foregroundColor(colors[colorIndex])
            Slider(value: $rotation, in: 0...360, step: 0.1).padding()
            Divider()

            Picker(selection: $colorIndex, label: Text("Color")) {
                ForEach ( 0 ..< colornames.count, id:\.self) { color in
                    Text(colornames[color]).foregroundColor(colors[color])
                }
            }
            .pickerStyle(.wheel)
            .padding()
            
            Spacer()
        }
    }
}

#Preview() {
    StateDemoView()
}
