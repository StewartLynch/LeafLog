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

struct PlantRow: View {
    @Environment(\.modelContext) private var modelContext
    let plant: Plant

    var body: some View {
        if plant.isDeleted || plant.modelContext == nil {
            EmptyView()
        } else {
            NavigationLink(value: plant) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(plant.name).font(.headline)
                    if plant.needsWater {
                        Label("Needs water", systemImage: "drop.fill")
                            .font(.subheadline)
                            .foregroundStyle(.blue)
                    } else {
                        Text("Water \(plant.nextWateringDate, format: .relative(presentation: .named))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .swipeActions(edge: .leading) {
                Button("Water", systemImage: "drop.fill") {
                    plant.water(in: modelContext)
                }
                .tint(.blue)
            }
            .swipeActions(edge: .trailing) {
                Button("Delete", systemImage: "trash", role: .destructive) {
                    modelContext.delete(plant)
                }
            }
        }
    }
}

#Preview("Plant Row", traits: .plantData) {
    @Previewable @Query(sort: \Plant.name) var plants: [Plant]
    NavigationStack {
        List {
            ForEach(plants) { PlantRow(plant: $0) }
        }
    }
}
