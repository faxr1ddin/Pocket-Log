//
//  SettingsView.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @State private var showingDeleteConfirmation = false
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    Text("Settings")
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.primaryText)
                        .padding(.horizontal, 20)
                        .padding(.top, 8)
                    
                    // Preferences Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("PREFERENCES")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.secondaryText)
                            .tracking(0.5)
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 0) {
                            // Currency Row
                            SettingsRow(
                                title: "Currency",
                                showDisclosure: true
                            ) {
                                HStack {
                                    Text(viewModel.selectedCurrency.rawValue)
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.secondaryText)
                                    
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 14, weight: .regular))
                                        .foregroundColor(.secondaryText)
                                }
                            }
                            .onTapGesture {
                                viewModel.showingCurrencyPicker.toggle()
                            }
                            
                            Divider()
                                .background(Color.border)
                                .padding(.leading, 20)
                            
                            // Dark Mode Row
                            SettingsRow(
                                title: "Dark Mode",
                                showDisclosure: false
                            ) {
                                Toggle("", isOn: $viewModel.isDarkModeEnabled)
                                    .toggleStyle(SwitchToggleStyle(tint: Color.primaryButton))
                                    .labelsHidden()
                            }
                        }
                        .background(Color.background)
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.border, lineWidth: 1)
                        )
                        .padding(.horizontal, 20)
                    }
                    
                    // Language Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("LANGUAGE")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.secondaryText)
                            .tracking(0.5)
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 0) {
                            // Language Row
                            SettingsRow(
                                title: "Language",
                                showDisclosure: true
                            ) {
                                HStack {
                                    Text(viewModel.selectedLanguage.rawValue)
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.secondaryText)
                                    
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 14, weight: .regular))
                                        .foregroundColor(.secondaryText)
                                }
                            }
                            .onTapGesture {
                                viewModel.showingLanguagePicker.toggle()
                            }
                        }
                        .background(Color.background)
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.border, lineWidth: 1)
                        )
                        .padding(.horizontal, 20)
                    }
                    
                    // Data Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("DATA")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.secondaryText)
                            .tracking(0.5)
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 0) {
                            // Export Data Row
                            SettingsRow(
                                title: "Export Data",
                                showDisclosure: true
                            ) {
                                Text("CSV")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(.secondaryText)
                            }
                            .onTapGesture {
                            }
                            
                            Divider()
                                .background(Color.border)
                                .padding(.leading, 20)
                            
                            // Delete All Data Row (Destructive)
                            Button(action: {
                                showingDeleteConfirmation = true
                            }) {
                                HStack {
                                    Text("Delete All Data")
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundColor(.destructive)
                                    
                                    Spacer()
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .background(Color.background)
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.border, lineWidth: 1)
                        )
                        .padding(.horizontal, 20)
                    }
                    
                    // Version Footer
                    VStack(spacing: 4) {
                        Text("PocketLog")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.primaryText)
                        
                        Text("Version 1.0.0")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.secondaryText)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 32)
                    .padding(.bottom, 40)
                }
                .padding(.vertical, 16)
            }
        }
        .sheet(isPresented: $viewModel.showingCurrencyPicker) {
            CurrencyPickerSheet(selectedCurrency: $viewModel.selectedCurrency)
                .presentationDetents([.height(300)])
        }
        .sheet(isPresented: $viewModel.showingLanguagePicker) {
            LanguagePickerSheet(selectedLanguage: $viewModel.selectedLanguage)
                .presentationDetents([.height(300)])
        }
        .alert("Delete All Data", isPresented: $showingDeleteConfirmation) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                viewModel.deleteAllData()
            }
        } message: {
            Text("This action cannot be undone. All your transactions and settings will be permanently deleted.")
        }
    }
}
