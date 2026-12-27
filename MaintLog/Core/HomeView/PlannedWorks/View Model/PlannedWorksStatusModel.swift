//
//  PlannedWorksStatusModel.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 27/12/2026.
//

import Foundation
import Combine
import SwiftData


enum PlannedWorksStatusModel: String, Codable, CaseIterable{
    
    case notStarted = "OPEN"
    case inProgress = "IN PROGRESS"
    case hold = "HOLD"
    case closed = "CLOSED"
    case cancel = "CNL"
}
