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

struct RoomEntity: AppEntity {
    let id: UUID
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Room"
    static let defaultQuery = RoomEntityQuery()
    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)", subtitle: "\(plantNames.count) plants")
    }
    
    @Property(title: "Name", description: "The room's name, such as kitchen")
    var name: String
    
    @Property(title: "Plants", description: "The names of the plants that live in this room")
    var plantNames: [String]
    
    init(_ room: Room) {
        id = room.id
        name = room.name
        plantNames = room.plants.map(\.name).sorted()
    }
    
}

struct RoomEntityQuery: EnumerableEntityQuery {
    @Dependency
    private var store: PlantStore
    
    func entities(for identifiers: [UUID]) async throws -> [RoomEntity] {
        try await store.rooms(for: identifiers)
    }
    
    func allEntities() async throws -> [RoomEntity] {
        try await store.allRooms()
    }
}
