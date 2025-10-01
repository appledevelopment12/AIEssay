//
//  EssayGenerateModel+CoreDataProperties.swift
//  
//
//  Created by Rohit on 22/08/25.
//
//

import Foundation
import CoreData

extension EssayGenerateModel {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<EssayGenerateModel> {
        return NSFetchRequest<EssayGenerateModel>(entityName: "EssayGenerateModel")
    }

    @NSManaged public var title: String?
    @NSManaged public var content: String?
    @NSManaged public var date: Date?
}
