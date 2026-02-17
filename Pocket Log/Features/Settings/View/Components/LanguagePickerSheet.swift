//
//  LanguagePickerSheet.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct LanguagePickerSheet: View {
    @Binding var selectedLanguage: Language
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Select Language")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.primaryText)
                
                Spacer()
                
                Button("Done") {
                    dismiss()
                }
                .font(.system(size: 17, weight: .regular))
                .foregroundColor(.primaryText)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            
            Picker("Language", selection: $selectedLanguage) {
                ForEach(Language.allCases) { language in
                    Text(language.rawValue)
                        .tag(language)
                        .font(.system(size: 17, weight: .regular))
                }
            }
            .pickerStyle(.wheel)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
        }
        .background(Color.background)
    }
}
