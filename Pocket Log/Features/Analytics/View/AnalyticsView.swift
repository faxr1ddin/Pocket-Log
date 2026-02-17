//
//  AnalyticsView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import CoreData

struct AnalyticsView: View {
    @StateObject private var viewModel: AnalyticsViewModel
    
    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(wrappedValue: AnalyticsViewModel(context: context))
    }
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    Text("Analytics")
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.primaryText)
                        .padding(.horizontal, 20)
                        .padding(.top, 8)
                    
                    // MARK: - Bar Chart Section
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Monthly Spending")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.primaryText)
                        
                        HStack(alignment: .top, spacing: 12) {
                            // Y-Axis Labels
                            VStack(alignment: .trailing, spacing: 0) {
                                ForEach(viewModel.yAxisLabels, id: \.self) { value in
                                    Text("$\(Int(value))")
                                        .font(.system(size: 10))
                                        .foregroundColor(.secondaryText)
                                        .frame(height: 30, alignment: .bottomTrailing)
                                }
                            }
                            .frame(height: 150)
                            
                            // Main Chart Area
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(alignment: .bottom, spacing: 0) {
                                    ForEach(viewModel.monthlyData) { data in
                                        VStack(spacing: 4) {
                                            Text("$\(Int(data.amount))")
                                                .font(.system(size: 10))
                                                .foregroundColor(.secondaryText)
                                                .lineLimit(1)
                                                .minimumScaleFactor(0.5)
                                            
                                            RoundedRectangle(cornerRadius: 4)
                                                .fill(Color.primaryButton)
                                                .frame(width: 24, height: viewModel.calculateBarHeight(for: data.amount))
                                                .animation(.spring(response: 0.6, dampingFraction: 0.7), value: data.amount)
                                        }
                                        .frame(maxWidth: .infinity)
                                    }
                                }
                                .frame(height: 150, alignment: .bottom)
                                
                                // X-Axis (Months)
                                HStack(spacing: 0) {
                                    ForEach(viewModel.monthlyData) { data in
                                        Text(data.month)
                                            .font(.system(size: 12))
                                            .foregroundColor(.secondaryText)
                                            .frame(maxWidth: .infinity)
                                    }
                                }
                            }
                        }
                    }
                    .padding(20)
                    .background(Color.secondaryBackground)
                    .cornerRadius(16)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.border, lineWidth: 1))
                    .padding(.horizontal, 20)
                    
                    // MARK: - Stat Cards
                    HStack(spacing: 16) {
                        StatCard(
                            title: "Highest Category",
                            value: viewModel.highestCategory.category,
                            subtitle: viewModel.formattedAmount(viewModel.highestCategory.amount),
                            isHighlighted: true
                        )
                        
                        StatCard(
                            title: "Daily Average",
                            value: viewModel.formattedAmount(viewModel.dailyAverage),
                            subtitle: "This month",
                            isHighlighted: false
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    // MARK: - Category Distribution
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Category Distribution")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.primaryText)
                        
                        VStack(spacing: 16) {
                            if viewModel.categoryDistribution.isEmpty {
                                Text("No expenses found")
                                    .foregroundColor(.secondaryText)
                                    .padding()
                            } else {
                                ForEach(viewModel.categoryDistribution) { category in
                                    CategoryDistributionRow(category: category)
                                    if category.id != viewModel.categoryDistribution.last?.id {
                                        Divider().background(Color.border)
                                    }
                                }
                            }
                        }
                    }
                    .padding(20)
                    .background(Color.secondaryBackground)
                    .cornerRadius(16)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.border, lineWidth: 1))
                    .padding(.horizontal, 20)
                    
                    Spacer().frame(height: 100)
                }
                .padding(.vertical, 16)
            }
        }
        .onAppear {
            viewModel.refreshData()
        }
    }
}
