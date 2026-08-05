//
//  NewIncidentView.swift
//  IncidentVoice
//
//  Created by Somtochukwu Idafum on 2026-08-04.
//

import SwiftUI

struct NewIncidentView: View {
    @State private var incidentStatus: IncidentStatus = .draft
    @State private var selectedIncidentType: IncidentType = .safetyConcern
    @State private var incidentDescription: String = "Enter incident Description"
    
    
    var body: some View {
        VStack {
            Text("Create a new Incident")
            
            //Display the State
            Text(incidentStatus.rawValue)
            
            Picker(selection: $selectedIncidentType, label: Text("Select incident type")) {
                //Iterate over the incidentType as a collection
                ForEach(IncidentType.allCases, id: \.self) {incidentType in
                    Text(incidentType.rawValue).tag(incidentType)
                }
            }
            
            
            TextEditor(text: $incidentDescription)

        }
    }
}

#Preview {
    NewIncidentView()
}
