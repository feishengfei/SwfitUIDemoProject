//
//  GreetingView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/15.
//

import SwiftUI

struct PoppedText: ViewModifier {
    let bgcolor: Color
    
    func body(content: Content) -> some View {
        content
            .fontWeight(.semibold)
            .padding()
            .foregroundStyle(Color.white)
            .background(bgcolor.opacity(0.4))
            .cornerRadius(20.0)
            .shadow(color: bgcolor, radius: 5, x: 10.0, y:10.0)
    }
    
    /*
     ## 触发自动成员构造器的规则（struct）

     1. 仅限于 **struct 结构体**；`class` 不会生成；
     2. 你**自己没有手写任何自定义 init**；只要你写了任意一个 init，编译器就不再生成这个自动的 member‑wise init；
     3. 所有存储属性（`let` / `var`）全部出现在自动 init 参数列表；
     4. 如果某个存储属性给了默认值，自动 init 的该参数就变成可选，可以不传。
     
     // ✨编译器自动合成，源码看不见，但真实存在
     init(bgcolor: Color) {
         self.bgcolor = bgcolor
     }
     */
}

/*
  syntactic sugar
 
 from:
 Text("Hello there!").poppedText(.green)
 
 to:
 Text("Hello there!").modifier(PoppedText(bgcolor: .green))
 */
extension View {
    func poppedText(_ color: Color) -> some View {
        self.modifier(PoppedText(bgcolor: color))
    }
}

struct TextView: View {
    let text: String
    let color: Color
    var body: some View {
        Text(text)
            .fontWeight(.semibold)
            .padding()
            .foregroundStyle(.white)
            .background(color.opacity(0.4))
            .cornerRadius(20)
            .shadow(color: color, radius: 5, x:10, y:10)
    }
}


struct GreetingView: View {
    var body: some View {
        
        VStack(alignment: .leading) {
            //Text("Hello there!").modifier(PoppedText(bgcolor: .green))
            Text("Hello there!").poppedText(.green)
            // Text("Welcome to Swift Programming").modifier(PoppedText(bgcolor: .gray))
            Text("Welcome to Swift Programming").poppedText(.gray)

            Text("Are you ready to,").poppedText(.yellow)
            Text("start exploring?").poppedText(.red)
            Text("Boom").poppedText(.purple)
            TextView(text:"soso", color:.blue)
            /*
                .fontWeight(.semibold)
                .padding()
                .foregroundStyle(Color.white)
                .background(.purple.opacity(0.4))
                .cornerRadius(20.0)
                .shadow(color: .purple, radius: 5, x: 10.0, y:10.0)
             */
            
            // modifier 可以给 Image 也加上泡泡效果
            Image(systemName: "star").poppedText(.pink)
            Image(systemName: "airplane").poppedText(.indigo)

        }
        .padding()
    }
}

#Preview {
    GreetingView()
}
