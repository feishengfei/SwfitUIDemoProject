//
//  DemoProjectApp.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/6.
//

import SwiftUI
import TipKit

/// The main entry point for the DemoProject application.
///
/**
 This `@main` struct conforms to the `App` protocol and defines the overall
 application life cycle. The body property returns a scene hierarchy, in this
 case a `WindowGroup` that presents the initial view to the user.
 
 The current configuration displays the `GreetingView`. Other example views
 such as `ContentView`, `StateDemoView`, and `StructuredConcurrencyView`
 are commented out and can be swapped in by uncommenting the desired line.
 
 The `DemoProjectApp` struct is automatically instantiated by the system
 when the app launches, so no explicit initialization code is required.
struct DemoProjectApp: App {
    var body: some Scene { /* ... */ }
}
 */



@main
struct DemoProjectApp: App {
    // @State private var language: String = "en"
    // @State private var layoutDirectionString: String = LEFT_TO_RIGHT
    @AppStorage("language") var language: String = "en"
    @AppStorage("languageDirectionString") var languageDirectionString: String = LEFT_TO_RIGHT

    var layoutDirection: LayoutDirection {
       languageDirectionString == LEFT_TO_RIGHT ?
            .leftToRight : .rightToLeft
    }
    
    var body: some Scene {
        WindowGroup {
            // ContentView()
            // StateDemoView()
            // StructuredConcurrencyView()
            MainView(
                language: $language,
                layoutDirectionString: $languageDirectionString)
            .environment(\.locale, Locale(identifier: language))
            .environment(\.layoutDirection, layoutDirection )
            .task {
                // unmask following line incase tips only show once
                // try? Tips.resetDatastore()
                
                // Configure and load your tips at app launch.
                do {
                    try Tips.configure([
                        .displayFrequency(.immediate),
                        .datastoreLocation(.applicationDefault)
                    ])
                }
                catch {
                    // Handle TipKit errors
                    print("Error initializing TipKit \(error.localizedDescription)")
                }
            }
        }
    }
}
