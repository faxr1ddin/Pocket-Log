//
//  CategoryButton.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct CategoryButton: View {
    let category: ExpenseCategory
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.primaryButton : Color.secondaryBackground)
                    .frame(width: 64, height: 64)
                    .overlay(
                        Image(systemName: category.iconName)
                            .font(.system(size: 24))
                            .foregroundColor(isSelected ? .white : .primaryText)
                    )
                
                Text(category.rawValue)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(isSelected ? .primaryText : .secondaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}
