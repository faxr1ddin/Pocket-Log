//
//  MainTabView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct MainTabView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var selectedTab: PocketTab = .home
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            // Content
            Group {
                switch selectedTab {
                case .home:
                    HomeView(context: viewContext)
                case .analytics:
                    AnalyticsView(context: viewContext)
                case .settings:
                    SettingsView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}
