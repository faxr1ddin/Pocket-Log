//
//  SettingsRow.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct SettingsRow<Content: View>: View {
    let title: String
    let showDisclosure: Bool
    let content: Content
    
    init(title: String, showDisclosure: Bool = false, @ViewBuilder content: () -> Content) {
        self.title = title
        self.showDisclosure = showDisclosure
        self.content = content()
    }
    
    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 17, weight: .regular))
                .foregroundColor(.primaryText)
            
            Spacer()
            
            content
            
            if showDisclosure {
                // Empty space since chevron is included in content
                // This maintains the pattern but lets content handle the chevron
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(Color.background)
        .contentShape(Rectangle())
    }
}
