//
//  Pocket_LogApp.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import CoreData

@main
struct Pocket_LogApp: App {
    
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            if hasSeenOnboarding {
                MainTabView()
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            } else {
                OnboardingView()
            }
        }
    }
}
