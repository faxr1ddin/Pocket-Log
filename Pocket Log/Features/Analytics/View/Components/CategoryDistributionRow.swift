//
//  CategoryDistributionRow.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct CategoryDistributionRow: View {
    let category: CategoryDistribution
    
    var body: some View {
        HStack {
            // Category Info
            HStack(spacing: 12) {
                // Icon
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.secondaryBackground)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: category.iconName)
                            .font(.system(size: 18))
                            .foregroundColor(.primaryText)
                    )
                
                Text(category.name)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundColor(.primaryText)
            }
            
            Spacer()
            
            // Percentage and Amount
            HStack(spacing: 16) {
                Text("\(category.percentage)%")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.primaryText)
                    .frame(width: 50, alignment: .trailing)
                
                Text(category.formattedAmount)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.secondaryText)
                    .frame(width: 80, alignment: .trailing)
            }
        }
    }
}

