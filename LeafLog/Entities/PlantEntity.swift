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
import CoreSpotlight

struct PlantEntity: AppEntity, IndexedEntity {
    static let defaultQuery = PlantEntityQuery()
    
    let id: UUID
    
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Plant"
    
    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)", subtitle: "\(detailLine)")
    }
    
    private var detailLine: String {
        [roomName, species].compactMap{$0}.filter {!$0.isEmpty}.joined(separator: " • ")
    }
    
    @Property(title: "Name", description: "The plant's name such as Monty", indexingKey: \.displayName)
    var name: String
    
    @Property(title: "Species", description: "The plant's species, such as Monstera deliciosa", indexingKey: \.kind)
    var species: String
    
    @Property(title: "Notes", description: "Free-form care notes the owner wrote about this plant", indexingKey: \.textContent)
    var notes: String
    
    @Property(title: "Room", description: "The name of the room the plant lives in, if it has one.", indexingKey: \.namedLocation)
    var roomName: String?
    
    @Property(title: "Watering Interval", description: "How often the plant needs water, in days, such as 7")
    var wateringIntervalDays: Int
    
    @Property(title: "Next Watering", description: "The date the plant is next due for water, in the person's time zone.")
    var nextWateringDate: Date
    
    @Property(title: "Light", description: "How much light the plant gets: low, medium, bright")
    var light: LightLevel
    
    @ComputedProperty(title: "Needs Water", description: "Whether the plant is due for water right now")
    var needsWater: Bool {nextWateringDate <= Date.now}
    
    init(_ plant: Plant) {
        id = plant.id
        name = plant.name
        species = plant.species
        roomName = plant.room?.name
        wateringIntervalDays = plant.wateringIntervalDays
        nextWateringDate = plant.nextWateringDate
        notes = plant.notes
        light = plant.light
    }
}

struct PlantEntityQuery: IndexedEntityQuery {
    
    func suggestedEntities() async throws -> [PlantEntity] {
        try await store.allPlants()
    }
    
    func reindexEntities(for identifiers: [UUID], indexDescription: CSSearchableIndexDescription) async throws {
        try await CSSearchableIndex.default().indexAppEntities(entities(for: identifiers))
    }
    
    func reindexAllEntities(indexDescription: CSSearchableIndexDescription) async throws {
        try await CSSearchableIndex.default().indexAppEntities(store.allPlants())
    }
    
    @Dependency
    private var store: PlantStore
    func entities(for identifiers: [UUID]) async throws -> [PlantEntity] {
        try await store.plants(for: identifiers)
    }
}
