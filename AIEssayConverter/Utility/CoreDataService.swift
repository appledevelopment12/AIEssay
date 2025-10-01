//
//  CoreDataService.swift
//  AIEssayConverter
//
//  Created by Rohit on 22/08/25.
//

import Foundation
import CoreData

class CoreDataManager {
    static let shared = CoreDataManager()
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "EssayModel") // आपका .xcdatamodeld का नाम
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Unresolved error: \(error)")
            }
        }
        return container
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    // MARK: - Save Essay
    func saveEssay(title: String, content: String) {
        let essay = EssayGenerateModel(context: context)
        essay.title = title
        essay.content = content
        essay.date = Date()
        
        saveContext()
    }
    
    // MARK: - Fetch Essays
    func fetchEssays() -> [EssayGenerateModel] {
        let request: NSFetchRequest<EssayGenerateModel> = EssayGenerateModel.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "date", ascending: false)]
        do {
            return try context.fetch(request)
        } catch {
            print("Error fetching essays: \(error)")
            return []
        }
    }
    
    // MARK: - Delete Essay
    func deleteEssay(_ essay: EssayGenerateModel) {
        context.delete(essay)
        saveContext()
    }
    
    // MARK: - Save Context
     func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Error saving context: \(error)")
            }
        }
    }
}
