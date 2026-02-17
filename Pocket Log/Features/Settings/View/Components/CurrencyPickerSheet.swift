//
//  CurrencyPickerSheet.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct CurrencyPickerSheet: View {
    @Binding var selectedCurrency: Currency
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Select Currency")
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
            
            Picker("Currency", selection: $selectedCurrency) {
                ForEach(Currency.allCases) { currency in
                    Text(currency.rawValue)
                        .tag(currency)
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
