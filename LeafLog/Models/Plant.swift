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
import Foundation
import SwiftData

enum LightLevel: String, Codable, CaseIterable, Identifiable, AppEnum {
    case low = "low"
    case medium = "medium"
    case bright = "bright"

    var id: String { rawValue }

    var label: String {
        switch self {
        case .low: "Low light"
        case .medium: "Medium light"
        case .bright: "Bright light"
        }
    }
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Light Level"
    static let caseDisplayRepresentations: [LightLevel : DisplayRepresentation] = [
        .low: "Low Light",
        .medium: "Medium Light",
        .bright: "Bright Light"
    ]
}

@Model
final class Plant {
    /// Stable identifier, minted once and persisted with the record.
    @Attribute(.unique) var id: UUID
    var name: String
    var species: String
    var wateringIntervalDays: Int
    var light: LightLevel
    var notes: String
    var dateAdded: Date

    var room: Room?

    @Relationship(deleteRule: .cascade, inverse: \CareLog.plant)
    var logs: [CareLog] = []

    init(
        id: UUID = UUID(),
        name: String,
        species: String = "",
        wateringIntervalDays: Int = 7,
        light: LightLevel = .medium,
        notes: String = "",
        dateAdded: Date = .now,
        room: Room? = nil
    ) {
        self.id = id
        self.name = name
        self.species = species
        self.wateringIntervalDays = wateringIntervalDays
        self.light = light
        self.notes = notes
        self.dateAdded = dateAdded
        self.room = room
    }

    // MARK: - Derived care state

    var lastWatered: Date? {
        logs.filter { $0.kind == .watered }.map(\.date).max()
    }

    /// The date the plant is next due for water. A plant that has never been
    /// watered is due from the day it was added.
    var nextWateringDate: Date {
        let base = lastWatered ?? dateAdded
        return Calendar.current.date(byAdding: .day, value: wateringIntervalDays, to: base) ?? base
    }

    var needsWater: Bool {
        nextWateringDate <= .now
    }

    func water(on date: Date = .now, in context: ModelContext) {
        context.insert(CareLog(date: date, kind: .watered, plant: self))
    }
}
