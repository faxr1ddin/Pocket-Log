//
//  CustomTabBar.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//
import SwiftUI

struct CustomTabBar: View {
    
    @Binding var selectedTab: PocketTab
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Top Divider
            Divider()
                .background(Color.gray.opacity(0.3))
            
            HStack {
                
                TabBarItem(
                    icon: "house",
                    title: "Home",
                    tab: .home,
                    selectedTab: $selectedTab
                )
                
                Spacer()
                
                TabBarItem(
                    icon: "chart.bar",
                    title: "Analytics",
                    tab: .analytics,
                    selectedTab: $selectedTab
                )
                
                Spacer()
                
                TabBarItem(
                    icon: "gearshape",
                    title: "Settings",
                    tab: .settings,
                    selectedTab: $selectedTab
                )
            }
            .padding(.horizontal, 40)
            .padding(.top, 12)
            .padding(.bottom, 24)
            .background(Color(.systemBackground))
        }
    }
}
