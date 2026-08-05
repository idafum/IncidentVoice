//
//  Incident.swift
//  IncidentVoice
//
//  Created by Somtochukwu Idafum on 2026-08-03.
//

import Foundation
import SwiftData

@Model class Incident {
    var createdAt: Date
    var createdBy: String
    var incidentType: IncidentType
    var incidentDescription: String
    var status: IncidentStatus
    
    init(createdAt: Date = .now, createdBy: String, incidentType: IncidentType, incidentDescription: String, status: IncidentStatus = .draft) {
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.incidentType = incidentType
        self.incidentDescription = incidentDescription
        self.status = status
    }
}
