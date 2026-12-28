//
//  PlannedWorksStatusModel.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 27/12/2026.
//

import Foundation
import SwiftUI



enum PlannedWorksStatusModel: String, Codable, CaseIterable{
    
    case notStarted = "OPEN"
    case inProgress = "IN PROGRESS"
    case hold = "HOLD"
    case closed = "CLOSED"
    case cancel = "CNL"
    
    
    var statusWPBadge: Color{
        switch self{
        case .notStarted:
            return .dangerForeground
        case .inProgress:
            return .progressForeground
        case .hold:
            return .holdForeground
        case .closed:
            return .successForeground
        case .cancel:
            return .warningForeground
        }
    }
    
    var titleWPStatus: String{
        switch self {
        case .notStarted:
            return "Open"
        case .inProgress:
            return "In Progress"
        case .cancel:
            return "cancel"
        case .hold:
            return "On Hold"
        case .closed:
            return "Closed"
        }
    }
}
