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
        VStack(alignment: .leading, spacing: 24) {
            //Title
            Text("Create a new Incident")
                .font(.title)
                .fontWeight(.bold)
            
            //Display the State
            Text(incidentStatus.rawValue)
            
            
            Text("Choose Incident Type")
            Picker(selection: $selectedIncidentType, label: Text("Select incident type")) {
                //Iterate over the incidentType as a collection
                ForEach(IncidentType.allCases, id: \.self) {incidentType in
                    Text(incidentType.rawValue).tag(incidentType)
                }
            }
            
            Text("Enter Incident Details")
            TextEditor(text: $incidentDescription)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading) //Use full available width
    }
}

#Preview {
    NewIncidentView()
}
