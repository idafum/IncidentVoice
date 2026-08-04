//
//  Incident.swift
//  IncidentVoice
//
//  Created by Somtochukwu Idafum on 2026-08-03.
//

import Foundation

class Incident {
    let createdAt: Date
    let createdBy: String
    let incidentType: IncidentType
    let description: String
    let status: IncidentStatus
    
    init(createdAt: Date = .now, createdBy: String, incidentType: IncidentType, description: String, status: IncidentStatus = .draft) {
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.incidentType = incidentType
        self.description = description
        self.status = status
    }
}
