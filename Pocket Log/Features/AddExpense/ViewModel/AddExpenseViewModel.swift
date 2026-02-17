//
//  AddExpenseViewModel.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import Combine
import CoreData

class AddExpenseViewModel: ObservableObject {
    @Published var amount: String = ""
    @Published var selectedCategory: ExpenseCategory = .shopping
    @Published var selectedDate: Date = Date()
    @Published var note: String = ""
    @Published var showingDatePicker: Bool = false
    
    private var context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func saveExpense() {
        guard let amountValue = Double(amount), amountValue > 0 else { return }
        
        let newExpense = Expense(context: context)
        newExpense.id = UUID()
        newExpense.amount = amountValue
        newExpense.category = selectedCategory.rawValue
        newExpense.date = selectedDate
        newExpense.note = note
        
        do {
            try context.save()
            print("Expense saved!")
        } catch {
            print("Failed to save expense: \(error)")
        }
    }
}



