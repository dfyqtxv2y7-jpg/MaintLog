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
    
    
}
