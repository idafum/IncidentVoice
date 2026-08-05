//
//  ContentView.swift
//  IncidentVoice
//
//  Created by Somtochukwu Idafum on 2026-07-27.
//

import SwiftUI
import SwiftData

struct ContentView: View {
//    @Environment(\.modelContext) private var modelContext
//    @Query private var items: [Item]

    var body: some View {
        NavigationStack {
            NavigationLink("New Incident") {
                NewIncidentView()
            }
        }
    }

}

#Preview {
    ContentView()
        .modelContainer(for: Incident.self)
}
