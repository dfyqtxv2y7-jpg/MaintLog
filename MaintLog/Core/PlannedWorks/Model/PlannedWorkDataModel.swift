//
//  PlaneedWorkDataModel.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import Foundation
import SwiftData
import Combine

@Model final class PlannedWorkDataModel{
    
    @Attribute(.unique)
    var id: UUID
    
   // @Attribute(.externalStorage)
    @Relationship(
        deleteRule: .cascade,
        inverse: \PlannedWorkPhotos.plannedWorks
    )
    var photosData: [PlannedWorkPhotos] = []
    
    var externalID: String
    var WPdescription: String
    var plannedStartDate: Date?
    var plannedEndDate: Date?
    var actualStartDate: Date?
    var actualEndtDate: Date?
    var status: String
    var hasWPReopened: Bool?
    var createdBy: String?
    var updatedBy: String?
    var createdAt: Date?
    var updatedAt: Date?
    var isDeleted: Bool?
    
    
    @Relationship(
        deleteRule: .nullify,
        inverse: \MaintLogDataModel.plannedWorks)
    
    var maintLogs: [MaintLogDataModel] = []
    
    init(id: UUID,
         externalID: String,
         WPdescription: String,
         plannedStartDate: Date? = nil,
         plannedEndDate: Date? = nil,
         actualStartDate: Date? = nil,
         actualEndtDate: Date? = nil,
         status: String,
         hasWPReopened: Bool? = nil,
         maintLogs: [MaintLogDataModel],
         createdBy: String? = nil,
         updatedBy: String? = nil,
         createdAt: Date? = nil,
         updatedAt: Date? = nil,
         //photoData: Data? = nil,
         isDeleted: Bool? = nil
    )
    
    {
        self.id = id
        self.externalID = externalID
        self.WPdescription = WPdescription
        self.plannedStartDate = plannedStartDate
        self.plannedEndDate = plannedEndDate
        self.actualStartDate = actualStartDate
        self.actualEndtDate = actualEndtDate
        self.status = status
        self.hasWPReopened = hasWPReopened
      //  self.photoData = photoData
        self.maintLogs = maintLogs
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.isDeleted = isDeleted
    }
}


