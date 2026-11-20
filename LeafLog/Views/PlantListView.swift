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

struct PlantListView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(NavigationModel.self) private var navigation
    @Query(sort: \Room.name) private var rooms: [Room]
    @Query(filter: #Predicate<Plant> { $0.room == nil }, sort: \Plant.name)
    private var unassigned: [Plant]
    @Query private var allPlants: [Plant]
    
    @State private var showingAddPlant = false
    @State private var showingAddRoom = false
    @State private var newRoomName = ""
    @State private var path: [Plant] = []

    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(rooms) { room in
                    Section {
                        ForEach(room.plants.filter {!$0.isDeleted && $0.modelContext != nil }.sorted { $0.name < $1.name }) { plant in
                            PlantRow(plant: plant)
                        }
                    } header: {
                        Label(room.name, systemImage: room.symbolName)
                    }
                }
                if !unassigned.isEmpty {
                    Section("No Room") {
                        ForEach(unassigned) { plant in
                            PlantRow(plant: plant)
                        }
                    }
                }
            }
            .navigationTitle("Leaf Log")
            .navigationDestination(for: Plant.self) { plant in
                PlantDetailView(plant: plant)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Menu {
                        Button("Add Plant", systemImage: "leaf") { showingAddPlant = true }
                        Button("Add Room", systemImage: "house") { showingAddRoom = true }
                    } label: {
                        Label("Add", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddPlant) {
                PlantFormView(plant: nil)
            }
            .alert("New Room", isPresented: $showingAddRoom) {
                TextField("Room name", text: $newRoomName)
                Button("Add") {
                    let name = newRoomName.trimmingCharacters(in: .whitespaces)
                    if !name.isEmpty { modelContext.insert(Room(name: name)) }
                    newRoomName = ""
                }
                Button("Cancel", role: .cancel) { newRoomName = "" }
            }
            .overlay {
                if rooms.isEmpty && unassigned.isEmpty {
                    ContentUnavailableView("No Plants Yet", systemImage: "leaf",
                                           description: Text("Tap + to add your first plant."))
                }
            }
        }
        .onChange(of: navigation.requestedPlantID, initial: true) { _, plantID in
            guard let plantID else { return }
            let descriptor = FetchDescriptor<Plant>(predicate: #Predicate { $0.id == plantID})
            if let plant = try? modelContext.fetch(descriptor).first {
                path = [plant]
            }
            navigation.requestedPlantID = nil
        }
        .onChange(of: allPlants.count) {
            path.removeAll{ $0.isDeleted || $0.modelContext == nil }
        }
    }
}

#Preview("Plant List", traits: .plantData) {
    PlantListView()
}

#Preview("Empty", traits: .emptyPlantData) {
    PlantListView()
}
