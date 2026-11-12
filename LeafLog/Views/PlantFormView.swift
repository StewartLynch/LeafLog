//
//----------------------------------------------
// Original project: LeafLog
//
// Follow me on Mastodon: https://iosdev.space/@StewartLynch
// Follow me on Threads: https://www.threads.net/@stewartlynch
// Follow me on Bluesky: https://bsky.app/profile/stewartlynch.bsky.social
// Follow me on X: https://x.com/StewartLynch
// Follow me on LinkedIn: https://linkedin.com/in/StewartLynch
// Email: slynch@createchsol.com
// Subscribe on YouTube: https://youTube.com/@StewartLynch
// Buy me a ko-fi:  https://ko-fi.com/StewartLynch
//----------------------------------------------
// Copyright © 2026 CreaTECH Solutions (Stewart Lynch). All rights reserved.


import SwiftUI
import SwiftData

/// Add a new plant (`plant == nil`) or edit an existing one.
struct PlantFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Room.name) private var rooms: [Room]

    let plant: Plant?

    @State private var name = ""
    @State private var species = ""
    @State private var interval = 7
    @State private var light: LightLevel = .medium
    @State private var notes = ""
    @State private var roomID: UUID?

    var body: some View {
        NavigationStack {
            Form {
                Section("Plant") {
                    TextField("Name", text: $name)
                    TextField("Species", text: $species)
                }
                Section("Care") {
                    Stepper("Water every \(interval) days", value: $interval, in: 1...60)
                    Picker("Light", selection: $light) {
                        ForEach(LightLevel.allCases) { Text($0.label).tag($0) }
                    }
                    Picker("Room", selection: $roomID) {
                        Text("None").tag(UUID?.none)
                        ForEach(rooms) { Text($0.name).tag(Optional($0.id)) }
                    }
                }
                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                }
            }
            .navigationTitle(plant == nil ? "New Plant" : "Edit Plant")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .onAppear(perform: load)
        }
    }

    private func load() {
        guard let plant else { return }
        name = plant.name
        species = plant.species
        interval = plant.wateringIntervalDays
        light = plant.light
        notes = plant.notes
        roomID = plant.room?.id
    }

    private func save() {
        let room = rooms.first { $0.id == roomID }
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        if let plant {
            plant.name = trimmed
            plant.species = species
            plant.wateringIntervalDays = interval
            plant.light = light
            plant.notes = notes
            plant.room = room
        } else {
            modelContext.insert(Plant(name: trimmed, species: species,
                                      wateringIntervalDays: interval, light: light,
                                      notes: notes, room: room))
        }
        dismiss()
    }
}

#Preview("New Plant", traits: .plantData) {
    PlantFormView(plant: nil)
}

#Preview("Edit Plant", traits: .plantData) {
    @Previewable @Query(sort: \Plant.name) var plants: [Plant]
    if let plant = plants.first {
        PlantFormView(plant: plant)
    }
}
