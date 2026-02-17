//
//  MonthlySpending.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct MonthlySpending: Identifiable {
    let id = UUID()
    let month: String
    let amount: Double
}
