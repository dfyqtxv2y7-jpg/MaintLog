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
    
    var externalID: String
    var WPdescription: String
    var plannedStartDate: Date?
    var plannedEndDate: Date?
    var actualStartDate: Date
    var actualEndtDate: Date?
    var status: String
    var hasWPReopened: Bool?
    
    @Relationship(
        deleteRule: .nullify,
        inverse: \MaintLogDataModel.plannedWorks)
    
    var maintLogs: [MaintLogDataModel] = []
    
    init(id: UUID,
         externalID: String,
         WPdescription: String,
         plannedStartDate: Date? = nil,
         plannedEndDate: Date? = nil,
         actualStartDate: Date,
         actualEndtDate: Date? = nil,
         status: String,
         hasWPReopened: Bool? = nil,
         maintLogs: [MaintLogDataModel])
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
        self.maintLogs = maintLogs
    }
}


