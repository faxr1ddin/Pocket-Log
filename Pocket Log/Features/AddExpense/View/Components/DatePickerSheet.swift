//
//  DatePickerSheet.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct DatePickerSheet: View {
    @Binding var selectedDate: Date
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Select Date")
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
            
            DatePicker(
                "",
                selection: $selectedDate,
                displayedComponents: .date
            )
            .datePickerStyle(.wheel)
            .labelsHidden()
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
        }
        .background(Color.background)
    }
}
