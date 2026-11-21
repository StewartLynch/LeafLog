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

import AppIntents
import SwiftUI
import SwiftData

struct PlantDetailView: View {
    @Environment(\.modelContext) private var modelContext
    let plant: Plant
    @State private var showingEdit = false

    private var sortedLogs: [CareLog] {
        plant.logs.sorted { $0.date > $1.date }
    }

    private var isRemoved: Bool {
        plant.isDeleted || plant.modelContext == nil
    }
    var body: some View {
        List {
            if isRemoved {
                ContentUnavailableView("Plant Deleted", systemImage: "leaf")
            } else {
                Section {
                    LabeledContent("Species", value: plant.species.isEmpty ? "Unknown" : plant.species)
                    LabeledContent("Room", value: plant.room?.name ?? "None")
                    LabeledContent("Light", value: plant.light.label)
                    LabeledContent("Water every", value: "\(plant.wateringIntervalDays) days")
                    if plant.needsWater {
                        Label("Needs water", systemImage: "drop.fill").foregroundStyle(.blue)
                    } else {
                        LabeledContent("Next watering") {
                            Text(plant.nextWateringDate, format: .dateTime.month().day())
                        }
                    }
                }

                if !plant.notes.isEmpty {
                    Section("Notes") { Text(plant.notes) }
                }

                Section("Care Log") {
                    if sortedLogs.isEmpty {
                        Text("No care recorded yet").foregroundStyle(.secondary)
                    }
                    ForEach(sortedLogs) { log in
                        Label {
                            Text(log.date, format: .dateTime.month().day().year())
                        } icon: {
                            Image(systemName: log.kind.symbolName)
                        }
                    }
                    .onDelete { offsets in
                        for index in offsets { modelContext.delete(sortedLogs[index]) }
                    }
                }
            }
        }
        .navigationTitle(isRemoved ? "" : plant.name)
        .userActivity("com.createchsol.LeafLog.\(plant.id.uuidString)", isActive: !isRemoved, { activity in
            activity.appEntityIdentifier = EntityIdentifier(for: PlantEntity.self, identifier: plant.id)
        })
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEdit = true }
            }
            ToolbarItem(placement: .bottomBar) {
                Button("Water Now", systemImage: "drop.fill") {
                    plant.water(in: modelContext)
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .sheet(isPresented: $showingEdit) {
            PlantFormView(plant: plant)
        }
    }
}

#Preview("Plant Detail", traits: .plantData) {
    @Previewable @Query(sort: \Plant.name) var plants: [Plant]
    NavigationStack {
        if let plant = plants.first {
            PlantDetailView(plant: plant)
        }
    }
}
