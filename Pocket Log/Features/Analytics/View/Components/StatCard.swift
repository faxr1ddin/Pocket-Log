//
//  StatCard.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let isHighlighted: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.secondaryText)
            
            if isHighlighted {
                Text(value)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.primaryText)
                
                Text(subtitle)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(.primaryText)
            } else {
                Text(value)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(.primaryText)
                
                Text(subtitle)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.secondaryText)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.secondaryBackground)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}
