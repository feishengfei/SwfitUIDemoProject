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
                
                Button {
                    language = "en"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "English")
                }
                Button {
                    language = "zh-Hans"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "简体中文")
                }
                Button {
                    language = "zh-Hant"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "繁体中文")
                }
                Button {
                    language = "ja"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "日本語")
                }
                Button {
                    language = "ko"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "한국어")
                }
                Button {
                    language = "de"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Deutsch")
                }
                Button {
                    language = "fr"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Français")
                }
                Button {
                    language = "es"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Español")
                }
                Button {
                    language = "it"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Italiano")
                }
                Button {
                    language = "pt-BR"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Português")
                }
                Button {
                    language = "ru"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Русский")
                }
                Button {
                    language = "sv"
                    layoutDirectionString = LEFT_TO_RIGHT
                } label: {
                    Text(verbatim: "Svenska")
                }
                Button {
                    language = "ar"
                    layoutDirectionString = RIGHT_TO_LEFT
                } label: {
                    Text(verbatim: "العربية")
                }
                Button {
                    language = "he"
                    layoutDirectionString = RIGHT_TO_LEFT
                } label: {
                    Text(verbatim: "Hebrew")
                }
            }
    }
}

#Preview {
    LanguageOptionView(language: .constant("en"), layoutDirectionString: .constant(LEFT_TO_RIGHT))
}
