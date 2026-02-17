//
//  OnboardingPageView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct OnboardingPageView: View {
    
    let title: String
    let description: String
    let systemImage: String
    
    var body: some View {
        VStack(spacing: 24) {
            
            Spacer()
            
            Image(systemName: systemImage)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .foregroundColor(.primary)
            
            Text(title)
                .font(.system(size: 30, weight: .semibold))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
            
            Text(description)
                .font(.system(size: 17))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
            
            Spacer()
        }
    }
}

