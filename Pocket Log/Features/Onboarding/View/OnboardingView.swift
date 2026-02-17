//
//  OnboardingView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct OnboardingView: View {
    
    @State private var currentPage = 0
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    var body: some View {
        VStack {
            
            TabView(selection: $currentPage) {
                
                OnboardingPageView(
                    title: "Track Your Spending",
                    description: "Monitor your expenses in a calm and simple way.",
                    systemImage: "wallet.pass"
                )
                .tag(0)
                
                OnboardingPageView(
                    title: "Understand Your Habits",
                    description: "See where your money goes with clear monthly insights.",
                    systemImage: "chart.bar"
                )
                .tag(1)
                
                OnboardingPageView(
                    title: "Stay in Control",
                    description: "Make better financial decisions with clarity.",
                    systemImage: "checkmark.circle"
                )
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            
            Spacer()
            
            Button(action: {
                if currentPage < 2 {
                    currentPage += 1
                } else {
                    hasSeenOnboarding = true
                }
            }) {
                Text(currentPage == 2 ? "Start Tracking" : "Next")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Color(.systemBackground))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color.primary)
                    .cornerRadius(16)
                    .padding(.horizontal, 20)
            }
            .padding(.bottom, 40)
        }
        .background(Color(.systemBackground))
    }
}
