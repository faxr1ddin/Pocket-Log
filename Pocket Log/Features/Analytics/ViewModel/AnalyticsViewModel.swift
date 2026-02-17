//
//  AnalyticsViewModel.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import CoreData
import Combine

class AnalyticsViewModel: ObservableObject {
    @Published var monthlyData: [MonthlySpending] = []
    @Published var categoryDistribution: [CategoryDistribution] = []
    @Published var highestCategory: (category: String, amount: Double) = ("None", 0.0)
    @Published var dailyAverage: Double = 0.0
    
    private var context: NSManagedObjectContext
    
    var maxMonthlyAmount: Double {
        let max = monthlyData.map { $0.amount }.max() ?? 0
        return max == 0 ? 500 : max * 1.2
    }
    
    var yAxisLabels: [Double] {
        let max = maxMonthlyAmount
        return [max, max * 0.75, max * 0.5, max * 0.25, 0]
    }
    
    init(context: NSManagedObjectContext) {
        self.context = context
        refreshData()
    }
    
    func refreshData() {
        let request = NSFetchRequest<Expense>(entityName: "Expense")
        
        do {
            let allExpenses = try context.fetch(request)
            calculateMonthlySpending(expenses: allExpenses)
            calculateCategoryDistribution(expenses: allExpenses)
            calculateStats(expenses: allExpenses)
        } catch {
            print("DEBUG: Analytics Fetch Failed: \(error)")
        }
    }
    
    func calculateBarHeight(for amount: Double) -> CGFloat {
        let availableHeight: CGFloat = 120
        guard maxMonthlyAmount > 0 else { return 0 }
        return CGFloat((amount / maxMonthlyAmount) * availableHeight)
    }
    
    private func calculateMonthlySpending(expenses: [Expense]) {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM"
        
        let grouped = Dictionary(grouping: expenses) { expense in
            formatter.string(from: expense.date ?? Date())
        }
        
        let calendar = Calendar.current
        var lastSixMonths: [String] = []
        for i in (0...5).reversed() {
            if let date = calendar.date(byAdding: .month, value: -i, to: Date()) {
                lastSixMonths.append(formatter.string(from: date))
            }
        }
        
        self.monthlyData = lastSixMonths.map { monthName in
            let total = grouped[monthName]?.reduce(0) { $0 + $1.amount } ?? 0
            return MonthlySpending(month: monthName, amount: total)
        }
    }
    
    private func calculateCategoryDistribution(expenses: [Expense]) {
        let totalSpending = expenses.reduce(0) { $0 + $1.amount }
        guard totalSpending > 0 else {
            self.categoryDistribution = []
            return
        }
        
        let grouped = Dictionary(grouping: expenses) { $0.category ?? "Other" }
        
        self.categoryDistribution = grouped.map { (name, items) in
            let amount = items.reduce(0) { $0 + $1.amount }
            let percentage = Int((amount / totalSpending) * 100)
            let icon = ExpenseCategory(rawValue: name)?.iconName ?? "questionmark"
            
            return CategoryDistribution(name: name, percentage: percentage, amount: amount, iconName: icon)
        }.sorted { $0.amount > $1.amount }
    }
    
    private func calculateStats(expenses: [Expense]) {
        if let topCat = categoryDistribution.first {
            highestCategory = (topCat.name, topCat.amount)
        } else {
            highestCategory = ("None", 0.0)
        }
        
        let calendar = Calendar.current
        let currentMonthExpenses = expenses.filter {
            calendar.isDate(Date(), equalTo: $0.date ?? Date(), toGranularity: .month)
        }
        let totalMonth = currentMonthExpenses.reduce(0) { $0 + $1.amount }
        let daysPassed = calendar.component(.day, from: Date())
        dailyAverage = totalMonth / Double(max(daysPassed, 1))
    }
    
    func formattedAmount(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        return formatter.string(from: NSNumber(value: amount)) ?? "$0.00"
    }
}
