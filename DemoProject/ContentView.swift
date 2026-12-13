//
//  ContentView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/6.
//

import SwiftUI

struct StandardTitle: ViewModifier {
    func body(content:Content) -> some View {
        content.font(.largeTitle)
            .background(Color.white)
            .border(Color.gray, width: 0.2)
            .shadow(color: Color.black, radius: 5, x:0, y:5)
    }
}

struct ContentView: View {
    @State private var vibrateOnRing = false
    
    let carStack = HStack {
        Text("Car Image")
        Image(systemName: "car.fill")
    }
    
    let commandStack = HStack {
        Text("command")
        Image(systemName: "command.circle.fill")
    }
    
    let airplane = HStack {
        Text("airplane")
        Image(systemName: "airplane")
    }
    
    let airpods = HStack {
        Text("airpods")
        Image(systemName: "airpods")
    }
    
    var stack1 : some View {
        VStack(alignment: .center, spacing: 15) {
            Text("Financial Results").font(.title)
            
            HStack(alignment: .top) {
                Text("Q1 Sales").font(.headline)
                Spacer()
                VStack(alignment: .leading) {
                    Text("January")
                    Text("February")
                    Text("March")
                }
                Spacer()
                VStack(alignment: .leading) {
                    Text("$1000")
                    Text("$200")
                    Text("$3000")
                }
                .padding(5)
            }
            .padding(5)
        }
        .padding(5)
    }
    
    var stack2 : some View {
        VStack {
            Group {
                Text("Sample Text")
                Text("Sample Text")
                Text("Sample Text")
                Text("Sample Text")
                Text("Sample Text")
            }
            Group {
                Text("Sample Text")
                Text("Sample Text")
                Text("Sample Text")
                Text("Sample Text")
                Text("Sample Text")
            }
        }
    }
   
    @State var myLayout: AnyLayout = AnyLayout(VStackLayout())
    
    var stack3 : some View {
        VStack {
            myLayout {
                Image(systemName: "goforward.10").resizable().aspectRatio(contentMode: .fit)
                Text("Hello")
                Text("World")
                Image(systemName: "gobackward.10").resizable().aspectRatio(contentMode: .fit)
            }
            
            HStack {
                Button {
                    myLayout = AnyLayout(HStackLayout())
                } label: { Text("HStack")}
                Button {
                    myLayout = AnyLayout(VStackLayout())
                } label: { Text("VStack")}
            }
        }
    }
    
    var stack4 : some View {
        HStack {
            Image(systemName: "airplane")
            Text("Flight               times:")
            Text("London")
        }
    }
    
    var stack5 : some View {
        HStack {
           Text("Hello World, how are you?")
                .font(.largeTitle)
                .border(Color.black)
                .frame(minWidth:0, maxWidth:.infinity, minHeight:100, maxHeight:.infinity, alignment: .center)
        }
    }
    var stack6 : some View {
        GeometryReader { geometry in
            VStack {
                Text("Hello World, how are You?")
                    .font(.largeTitle)
                    .frame(width: geometry.size.width/2, height:(geometry.size.height/4)*3)
                Text("Goodby World")
                    .font(.largeTitle)
                    .frame(width: geometry.size.width/3, height:(geometry.size.height/4))
            }
        }
    }
    
    var body: some View {
        VStack (spacing: 20){
            stack1
            /*stack2 */
            stack3
            stack4.font(.largeTitle)
            stack5
            stack6
            Label("Wellcome to SwiftUI", systemImage: "person.circle.fill").font(.largeTitle)
            Label(title: {
                Text("Welcome to SwiftUI")
            }, icon: {
                Circle().fill(Color.red).frame(width:25, height:25)
            })
            .font(.largeTitle)
            .background(Color.white)
            .border(Color.gray, width: 0.2)
            .shadow(color: Color.black, radius: 5, x: 0, y: 5)
            HStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world").font(.largeTitle)
            }
            Button(action: {
                print("clicked")
            }, label: {Text("click me").font(.largeTitle)} )
            Label(/*@START_MENU_TOKEN@*/"Label"/*@END_MENU_TOKEN@*/, systemImage: "22.circle").imageScale(.large)
            HStack {
                Toggle(isOn: $vibrateOnRing) {
                    Text("Viberate on ring").foregroundStyle(.red)
                }
            }
            List {
                Text("A List Item")
                Text("A Second List Item")
                Text("A Third List Item")
            }
            /*
            HStack{
                Capsule()
                Circle()
                Divider()
                Color(red: /*@START_MENU_TOKEN@*/0.5/*@END_MENU_TOKEN@*/, green: /*@START_MENU_TOKEN@*/0.5/*@END_MENU_TOKEN@*/, blue: /*@START_MENU_TOKEN@*/0.5/*@END_MENU_TOKEN@*/)
                RoundedRectangle(cornerRadius: 22)
            }
            */
            HStack {
                
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world").font(.largeTitle)
            }
            Button(action:{print("Download")}) {
                Image(systemName: "square.and.arrow.down").resizable().aspectRatio(contentMode: .fit)
            }
        }
        .padding(10)
    }
}


#Preview() {
    ContentView()
}
