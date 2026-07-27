//
//  Item.swift
//  IncidentVoice
//
//  Created by Somtochukwu Idafum on 2026-07-27.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
