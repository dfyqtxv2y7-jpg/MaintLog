//
//  MaintLogDataModel.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 29/08/2026.
//

import Foundation
import SwiftData

@Model
final class MaintLogDataModel {
    @Attribute(.unique)
    var id: UUID
    
    @Attribute(.unique)
    var mainLogNumber: String
    
    //--RELATION
    @Relationship(
        deleteRule: .cascade,
        inverse: \OilUpliftDataModel.maintLog
    )
    var oilUplift: OilUpliftDataModel?
    
    
    //--FLIGHT
    var departurePreviousAirport: String
    var departurePreviousTime: Date?
    var arrivalPreviousAirport: String
    var arrivalPreviousTime: Date?
    var flightNumberPreviousFlight: String //--poprzedni lot
    var departureScheduleAirport: String?
    var departureScheduleTime: Date?
    var arrivalScheduleAirport: String?
    var flightNumberScheduleFlight: String?
    //--nastepny lot
    
    //--AC
    var aircraftRegistration: String
    var aircraftType: String
    var aircraftSubType: String
    
    //--infoLog
    var referenceNo: String
    var station: String
    var status: String
    var hasDefect: Bool?
    var hasPlannedWork: Bool?
    var hasOilUplift: Bool?
    var hasReport: Bool?
    var plannedWorks: PlannedWorkDataModel?
    var customer: CustomerDataModel?
    
    
    //--audit
    var createdBy: String?
    var updatedBy: String?
    var createdAt: Date?
    var updatedAt: Date?
    
    init(id: UUID,
         mainLogNumber: String,
         departurePreviousAirport: String,
         departurePreviousTime: Date? = nil,
         arrivalPreviousAirport: String,
         arrivalPreviousTime: Date? = nil,
         flightNumberPreviousFlight: String,
         departureScheduleAirport: String? = nil,
         departureScheduleTime: Date? = nil,
         arrivalScheduleAirport: String? = nil,
         flightNumberScheduleFlight: String? = nil,
         aircraftRegistration: String,
         aircraftType: String,
         aircraftSubType: String,
         referenceNo: String,
         station: String,
         status: String,
         hasDefect: Bool? = nil,
         hasPlannedWork: Bool? = nil,
         hasOilUplift: Bool? = nil,
         hasReport: Bool? = nil,
         customer: CustomerDataModel? = nil,
         createdBy: String? = nil,
         updatedBy: String? = nil,
         createdAt: Date? = nil,
         updatedAt: Date? = nil)
    {
        self.id = id
        self.mainLogNumber = mainLogNumber
        self.departurePreviousAirport = departurePreviousAirport
        self.departurePreviousTime = departurePreviousTime
        self.arrivalPreviousAirport = arrivalPreviousAirport
        self.arrivalPreviousTime = arrivalPreviousTime
        self.flightNumberPreviousFlight = flightNumberPreviousFlight
        self.departureScheduleAirport = departureScheduleAirport
        self.departureScheduleTime = departureScheduleTime
        self.arrivalScheduleAirport = arrivalScheduleAirport
        self.flightNumberScheduleFlight = flightNumberScheduleFlight
        self.aircraftRegistration = aircraftRegistration
        self.aircraftType = aircraftType
        self.aircraftSubType = aircraftSubType
        self.referenceNo = referenceNo
        self.station = station
        self.status = status
        self.hasDefect = hasDefect
        self.hasPlannedWork = hasPlannedWork
        self.hasOilUplift = hasOilUplift
        self.hasReport = hasReport
        self.plannedWorks = plannedWorks
        self.customer = customer
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}


