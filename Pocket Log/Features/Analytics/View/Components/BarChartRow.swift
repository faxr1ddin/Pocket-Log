//
//  BarChartRow.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct BarChartRow: View {
    let data: MonthlySpending
    
    var body: some View {
        HStack(spacing: 8) {
            // Bar
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.primaryButton)
                .frame(width: CGFloat(data.amount / 2600 * 200), height: 24)
            
            // Value label
            Text("$\(Int(data.amount))")
                .font(.system(size: 12, weight: .regular))
                .foregroundColor(.secondaryText)
        }
    }
}
