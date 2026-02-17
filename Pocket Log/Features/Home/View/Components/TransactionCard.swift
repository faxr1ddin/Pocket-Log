//
//  TransactionCard.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import CoreData
import SwiftUI

struct TransactionCard: View {
    let transaction: Expense
    
    var body: some View {
        let category = ExpenseCategory(rawValue: transaction.category ?? "") ?? .shopping
        
        HStack(spacing: 12) {
            // Icon
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondaryBackground)
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: category.iconName)
                        .font(.system(size: 20))
                        .foregroundColor(.primaryText)
                )
            
            // Details
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(category.rawValue)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.primaryText)
                    
                    Text("·")
                        .font(.system(size: 17))
                        .foregroundColor(.secondaryText)
                    
                    Text(transaction.note ?? "No description")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.secondaryText)
                        .lineLimit(1)
                }
                
                Text((transaction.date ?? Date()).formatted(date: .abbreviated, time: .omitted))
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.secondaryText)
            }
            
            Spacer()
            
            Text(String(format: "$%.2f", transaction.amount))
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.primaryText)
        }
        .padding(16)
        .background(Color.background)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}
