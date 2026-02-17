//
//  Language.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

enum Language: String, CaseIterable, Identifiable {
    case english = "English"
    case russian = "Russian"
    case uzbek = "Uzbek"
    
    var id: String { self.rawValue }
}
