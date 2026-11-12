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


import Foundation
import SwiftData

/// Sample data for first launch.
///
/// The identifiers are fixed literals on purpose: they are minted once here,
/// stored with the records, and never regenerated. That is the "stable id"
/// rule App Intents entities depend on.
enum SeedData {
    private static func id(_ string: String) -> UUID {
        UUID(uuidString: string)!
    }

    @MainActor
    static func seedIfNeeded(in context: ModelContext) {
        let existing = (try? context.fetchCount(FetchDescriptor<Room>())) ?? 0
        guard existing == 0 else { return }

        let living = Room(id: id("A1000000-0000-0000-0000-000000000001"), name: "Living Room", symbolName: "sofa")
        let kitchen = Room(id: id("A1000000-0000-0000-0000-000000000002"), name: "Kitchen", symbolName: "fork.knife")
        let bedroom = Room(id: id("A1000000-0000-0000-0000-000000000003"), name: "Bedroom", symbolName: "bed.double")
        [living, kitchen, bedroom].forEach(context.insert)

        let now = Date.now
        let day: TimeInterval = 86_400

        let plants: [Plant] = [
            Plant(id: id("B2000000-0000-0000-0000-000000000001"), name: "Monty", species: "Monstera deliciosa",
                  wateringIntervalDays: 7, light: .bright, notes: "Wipe the leaves monthly.",
                  dateAdded: now - 30 * day, room: living),
            Plant(id: id("B2000000-0000-0000-0000-000000000002"), name: "Figgy", species: "Ficus lyrata",
                  wateringIntervalDays: 10, light: .bright, notes: "Hates being moved.",
                  dateAdded: now - 30 * day, room: living),
            Plant(id: id("B2000000-0000-0000-0000-000000000003"), name: "Basil", species: "Ocimum basilicum",
                  wateringIntervalDays: 2, light: .bright, notes: "Pinch the flowers.",
                  dateAdded: now - 20 * day, room: kitchen),
            Plant(id: id("B2000000-0000-0000-0000-000000000004"), name: "Aloe", species: "Aloe vera",
                  wateringIntervalDays: 14, light: .medium, notes: "Let the soil dry out fully.",
                  dateAdded: now - 40 * day, room: kitchen),
            Plant(id: id("B2000000-0000-0000-0000-000000000005"), name: "Snakey", species: "Dracaena trifasciata",
                  wateringIntervalDays: 14, light: .low, notes: "Almost impossible to kill.",
                  dateAdded: now - 50 * day, room: bedroom),
            Plant(id: id("B2000000-0000-0000-0000-000000000006"), name: "Pothos", species: "Epipremnum aureum",
                  wateringIntervalDays: 7, light: .low, dateAdded: now - 25 * day, room: bedroom),
        ]
        plants.forEach(context.insert)

        // Watering history that leaves a mix of due and not-yet-due plants.
        let history: [(Int, Double)] = [(0, 3), (1, 2), (2, 3), (3, 5), (4, 4), (5, 9)]
        for (index, daysAgo) in history {
            context.insert(CareLog(date: now - daysAgo * day, kind: .watered, plant: plants[index]))
        }
    }
}
