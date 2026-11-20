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
import Foundation
import SwiftData

@ModelActor
actor PlantStore {
    func plants(for ids: [UUID]) throws -> [PlantEntity] {
        let descriptor = FetchDescriptor<Plant>(predicate: #Predicate{ ids.contains($0.id)})
        return try modelContext.fetch(descriptor).map { plant in
            PlantEntity(plant)
        }
    }
    
    func rooms(for ids: [UUID]) throws -> [RoomEntity] {
        let descriptor = FetchDescriptor<Room>(predicate:  #Predicate{ ids.contains($0.id)})
        return try modelContext.fetch(descriptor).map { room in
        RoomEntity(room)
        }
    }
    
    func allRooms() throws -> [RoomEntity] {
        let descriptor = FetchDescriptor<Room>(sortBy: [SortDescriptor(\.name)])
        return try modelContext.fetch(descriptor).map { room in
            RoomEntity(room)
        }
    }
    
    func syncSpotlightIndex() async throws {
        let plants = try allPlants()
        try await CSSearchableIndex.default().deleteAppEntities(ofType: PlantEntity.self)
        try await CSSearchableIndex.default().indexAppEntities(plants)
    }
    
    func allPlants() throws -> [PlantEntity] {
        let descriptor = FetchDescriptor<Plant>(sortBy: [SortDescriptor(\.name)])
        return try modelContext.fetch(descriptor).map { plant in
            PlantEntity(plant)
        }
    }
    
    func water(plantID: UUID) async throws -> PlantEntity {
        let container = modelContainer
        return try await MainActor.run {
            let context = container.mainContext
            let descriptor = FetchDescriptor<Plant>(predicate: #Predicate{ $0.id == plantID})
            guard let plant = try context.fetch(descriptor).first else {
                throw PlantError.notFound
            }
            plant.water(in: context)
            try context.save()
            return PlantEntity(plant)
        }
    }
    
    func updateSchedule(plantID: UUID, schedule: CareSchedule) async throws -> PlantEntity {
        let container = modelContainer
        return try await MainActor.run {
            let context = container.mainContext
            let descriptor = FetchDescriptor<Plant>(predicate: #Predicate{ $0.id == plantID})
            guard let plant = try context.fetch(descriptor).first else {
                throw PlantError.notFound
            }
            if let days = schedule.wateringIntervalDays { plant.wateringIntervalDays = days }
            if let light = schedule.light { plant.light = light }
            if let notes = schedule.notes { plant.notes = notes }
            try context.save()
            return PlantEntity(plant)
        }
    }
    
    func deletePlant(plantID: UUID) async throws {
        let container = modelContainer
        try await MainActor.run {
            let context = container.mainContext
            let descriptor = FetchDescriptor<Plant>(predicate: #Predicate{ $0.id == plantID})
            guard let plant = try context.fetch(descriptor).first else {
                throw PlantError.notFound
            }
            context.delete(plant)
            try context.save()
        }
    }
}
