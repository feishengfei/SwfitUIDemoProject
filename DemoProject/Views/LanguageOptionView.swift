//
//  LanguageOptionView.swift
//  DemoProject
//
//  Created by 周翔 on 2026/12/17.
//

import SwiftUI

struct LanguageOptionView: View {
    @Binding var language: String
    @Binding var layoutDirectionString: String
    
    var body: some View {
        Image(systemName: "gearshape.fill")
            .contextMenu {
                
                Button("English") {
                    language = "en"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("简体中文") {
                    language = "zh-Hans"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("繁体中文") {
                    language = "zh-Hant"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("日本語") {
                    language = "ja"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("한국어") {
                    language = "ko"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Deutsch") {
                    language = "de"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Français") {
                    language = "fr"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Español") {
                    language = "es"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Italiano") {
                    language = "it"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Português") {
                    language = "pt-BR"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Русский") {
                    language = "ru"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("Svenska") {
                    language = "sv"
                    layoutDirectionString = LEFT_TO_RIGHT
                }
                Button("العربية") {
                    language = "ar"
                    layoutDirectionString = RIGHT_TO_LEFT
                }
                Button("Hebrew") {
                    language = "he"
                    layoutDirectionString = RIGHT_TO_LEFT
                }
            }
    }
}

#Preview {
    LanguageOptionView(language: .constant("en"), layoutDirectionString: .constant(LEFT_TO_RIGHT))
}
