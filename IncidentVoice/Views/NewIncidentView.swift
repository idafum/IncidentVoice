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
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Create a new Incident")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(incidentStatus.rawValue)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        
            VStack(alignment: .leading, spacing: 8) {
                Text("Choose Incident Type")
                    .font(.headline)
                
                Picker(selection: $selectedIncidentType, label: Text("Select incident type")) {
                    //Iterate over the incidentType as a collection
                    ForEach(IncidentType.allCases, id: \.self) {incidentType in
                        Text(incidentType.rawValue).tag(incidentType)
                    }
                }
                .pickerStyle(.palette)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Enter Incident Details")
                    .font(.headline)
                TextEditor(text: $incidentDescription)
                    .frame(minHeight: 160)
                    .padding(8)
                    .scrollContentBackground(.hidden)
                    .background(.secondary.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading) //Use full available width
    }
}

#Preview {
    NewIncidentView()
}
