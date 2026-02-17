//
//  ExpenseCategory.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

enum ExpenseCategory: String, CaseIterable, Identifiable {
    case shopping = "Shopping"
    case coffee = "Coffee"
    case transport = "Transport"
    case home = "Home"
    case food = "Food"
    case health = "Health"
    case tech = "Tech"
    case clothing = "Clothing"
    
    var id: String { self.rawValue }
    
    var iconName: String {
        switch self {
        case .shopping: return "bag"
        case .coffee: return "cup.and.saucer"
        case .transport: return "car"
        case .home: return "house"
        case .food: return "fork.knife"
        case .health: return "heart"
        case .tech: return "desktopcomputer"
        case .clothing: return "tshirt"
        }
    }
}
