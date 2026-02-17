//
//  SettingsViewModel.swift
//  Pocket Log
//
//  Created by Faxriddin Mo'ydinxonov on 2/17/26.
//

import SwiftUI
import Combine
import CoreData

class SettingsViewModel: ObservableObject {
    @Published var selectedCurrency: Currency = .usd
    @Published var selectedLanguage: Language = .english
    @Published var isDarkModeEnabled: Bool = false
    @Published var showingCurrencyPicker = false
    @Published var showingLanguagePicker = false
    
    private let viewContext = PersistenceController.shared.container.viewContext

    func deleteAllData() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = NSFetchRequest(entityName: "Expense")
        
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        deleteRequest.resultType = .resultTypeObjectIDs

        do {
            let result = try viewContext.execute(deleteRequest) as? NSBatchDeleteResult
            let objectIDArray = result?.result as? [NSManagedObjectID] ?? []

            let changes = [NSDeletedObjectsKey: objectIDArray]
            NSManagedObjectContext.mergeChanges(fromRemoteContextSave: changes, into: [viewContext])
            
            try viewContext.save()
            
            print("Successfully cleared all expenses.")
            
        } catch {
            print("Error deleting Core Data: \(error.localizedDescription)")
            
            manualDeleteFallback()
        }
    }
    
    private func manualDeleteFallback() {
        let fetchRequest: NSFetchRequest<Expense> = Expense.fetchRequest()
        if let results = try? viewContext.fetch(fetchRequest) {
            for object in results {
                viewContext.delete(object)
            }
            try? viewContext.save()
        }
    }
}
