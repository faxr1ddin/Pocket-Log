//
//  HomeView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import CoreData

struct HomeView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var viewModel: HomeViewModel
    @State private var showingAddExpense = false
    
    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(context: context))
    }
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    // Header with balance
                    VStack(alignment: .leading, spacing: 8) {
                        Text("This Month")
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.secondaryText)
                        
                        Text(viewModel.formattedAmount(viewModel.currentMonthBalance))
                            .font(.system(size: 32, weight: .semibold))
                            .foregroundColor(.primaryText)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    
                    // Divider
                    Rectangle()
                        .fill(Color.border)
                        .frame(height: 1)
                        .padding(.horizontal, 20)
                    
                    // Recent Transactions Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Recent Transactions")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.primaryText)
                            .padding(.horizontal, 20)
                        
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.recentTransactions) { expense in
                                TransactionCard(transaction: expense)
                                    .padding(.horizontal, 20)
                            }
                        }
                    }
                }
                .padding(.vertical, 20)
                .onAppear {
                    viewModel.fetchExpenses()
                }
            }
            .background(Color.background)
            
            // Floating Action Button
            Button(action: { showingAddExpense = true }) {
                Image(systemName: "plus")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.primaryButton)
                    .clipShape(Circle())
            }
            .padding(.trailing, 20)
            .padding(.bottom, 90) // Above tab bar
        }
        .sheet(isPresented: $showingAddExpense) {
            AddExpenseView(context: viewContext)
        }
    }
}
