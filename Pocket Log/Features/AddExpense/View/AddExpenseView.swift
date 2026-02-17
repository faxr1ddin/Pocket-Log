//
//  AddExpenseView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import CoreData

struct AddExpenseView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel: AddExpenseViewModel
    @FocusState private var isAmountFocused: Bool
    
    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(wrappedValue: AddExpenseViewModel(context: context))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.background.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        // Amount Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Amount")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.secondaryText)
                            
                            HStack(alignment: .firstTextBaseline, spacing: 4) {
                                Text("$")
                                    .font(.system(size: 32, weight: .semibold))
                                    .foregroundColor(.primaryText)
                                
                                TextField("0.00", text: $viewModel.amount)
                                    .font(.system(size: 32, weight: .semibold))
                                    .foregroundColor(.primaryText)
                                    .keyboardType(.decimalPad)
                                    .focused($isAmountFocused)
                                    .multilineTextAlignment(.leading)
                                    .onAppear {
                                        isAmountFocused = true
                                    }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(Color.clear)
                            .cornerRadius(16)
                            //                            .overlay(
                            //                                RoundedRectangle(cornerRadius: 16)
                            //                                    .stroke(Color.border, lineWidth: 1)
                            //                            )
                        }
                        
                        // Category Section
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Category")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.secondaryText)
                            
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 12) {
                                ForEach(ExpenseCategory.allCases) { category in
                                    CategoryButton(
                                        category: category,
                                        isSelected: viewModel.selectedCategory == category,
                                        action: { viewModel.selectedCategory = category }
                                    )
                                }
                            }
                        }
                        
                        // Date Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Date")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.secondaryText)
                            
                            Button(action: { viewModel.showingDatePicker.toggle() }) {
                                HStack {
                                    Text(viewModel.selectedDate.formatted(date: .numeric, time: .omitted))
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.primaryText)
                                    
                                    Spacer()
                                    
                                    Image(systemName: "calendar")
                                        .font(.system(size: 17))
                                        .foregroundColor(.secondaryText)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .background(Color.secondaryBackground)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.border, lineWidth: 1)
                                )
                            }
                        }
                        
                        // Note Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Note (Optional)")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.secondaryText)
                            
                            TextField("Add a description...", text: $viewModel.note)
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.primaryText)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .background(Color.secondaryBackground)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.border, lineWidth: 1)
                                )
                        }
                        
                        // Save Button
                        Button(action: {
                            viewModel.saveExpense()
                            dismiss()
                        }) {
                            Text("Save Expense")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(Color.primaryButton)
                                .cornerRadius(16)
                        }
                        .padding(.top, 8)
                        
                        // Cancel Button
                        Button(action: { dismiss() }) {
                            Text("Cancel")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.secondaryText)
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 24)
                }
            }
            .navigationTitle("Add Expense")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $viewModel.showingDatePicker) {
                DatePickerSheet(selectedDate: $viewModel.selectedDate)
                    .presentationDetents([.height(300)])
            }
        }
    }
}
