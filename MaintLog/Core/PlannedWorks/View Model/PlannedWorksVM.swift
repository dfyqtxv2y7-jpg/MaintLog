//
//  PlannedWorksVM.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 27/12/2026.
//

import Foundation
import SwiftData
import Combine

@MainActor final class PlannedWorksVM: ObservableObject{
 
    //--GLOBAL
    @Published var saveError: String?
    
    
    //--ID
    private var currentWPID = 10000
    
    
    
    //--FUNC
        //--ID
    private func createWPID() -> (id: UUID, numberID: String) {
        
        let id = UUID()
        
        currentWPID += 1
        
        return(
            id: id,
            numberID: "WP-\(currentWPID)",
        )
    }
    
        //--SAVE
    private func saveWP(
        in modelContext: ModelContext,
        id: UUID,
        externalID: String,
        WPdescription: String,
        plannedStartDate: Date? = nil,
        plannedEndDate: Date? = nil,
        actualStartDate: Date?,
        actualEndtDate: Date? = nil,
        hasWPReopened: Bool? = nil,
        maintLogs: [MaintLogDataModel],
        photoDatas: [Data] = [],
        createdBy: String? = nil,
        updatedBy: String? = nil,
        createdAt: Date? = nil,
        updatedAt: Date? = nil
    ) -> PlannedWorkDataModel? {
        
        //--STATUS
        let status: PlannedWorksStatusModel
        
        if actualEndtDate != nil{
            status = .closed
        }
        else if actualStartDate != nil {
            status = .inProgress
        } else {
            status = .notStarted
        }
        
        let now = Date()
        
        let WP = PlannedWorkDataModel(
            id: id,
            externalID: externalID,
            WPdescription: WPdescription,
            plannedStartDate: plannedStartDate,
            plannedEndDate: plannedEndDate,
            actualStartDate: actualStartDate,
            actualEndtDate: actualEndtDate,
            status: status.rawValue,
            hasWPReopened: false,
            maintLogs: maintLogs,
            createdAt: now,
            updatedAt: now
        )
        WP.photosData = photoDatas
            .prefix(PlannedWorkPhotoSettings.maxPhotoCount)
            .map { PlannedWorkPhotos(data: $0) }
        modelContext.insert(WP)
        
        do{
            try modelContext.save()
            saveError = nil
            return WP
        } catch {
            modelContext.rollback()
            saveError = error.localizedDescription
            return nil
        }
    }
    
//    func saveWPForm(){
//        
//        let identity = createWPID()
//        
//        saveWP(
//            in modelContext: ModelContext,
//            id: identity.id,
//            externalID: identity.numberID,
//            WPdescription: wpDescription
//        )
//        )
//    }
    
    
    func saveWPForm(
        in modelContext: ModelContext,
        externalID: String,
        WPdescription: String,
        plannedStartDate: Date? = nil,
        plannedEndDate: Date? = nil,
        actualStartDate: Date? = nil,
        actualEndtDate: Date? = nil,
        hasWPReopened: Bool? = false,
        maintLogs: [MaintLogDataModel] = [],
        photoDatas: [Data] = [],
        createdBy: String? = nil
    ) -> PlannedWorkDataModel? {
        let identity = createWPID()

//        return saveWP(
//            in: modelContext,
//            id: identity.id,
//            externalID: externalID,
//            WPdescription: WPdescription,
//            plannedStartDate: plannedStartDate,
//            plannedEndDate: plannedEndDate,
//            actualStartDate: actualStartDate,
//            actualEndtDate: actualEndtDate,
//            hasWPReopened: hasWPReopened,
//            maintLogs: maintLogs,
//            createdBy: createdBy
//        )
        
        return saveWP(
                in: modelContext,
                id: identity.id,
                externalID: externalID,
                WPdescription: WPdescription,
                plannedStartDate: plannedStartDate,
                plannedEndDate: plannedEndDate,
                actualStartDate: actualStartDate,
                actualEndtDate: actualEndtDate,
                hasWPReopened: hasWPReopened,
                maintLogs: maintLogs,
                photoDatas: photoDatas,
                createdBy: createdBy
            )
    }
}
