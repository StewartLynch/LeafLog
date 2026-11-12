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

enum CareKind: String, Codable, CaseIterable, Identifiable {
    case watered
    case fertilized

    var id: String { rawValue }

    var label: String {
        switch self {
        case .watered: "Watered"
        case .fertilized: "Fertilized"
        }
    }

    var symbolName: String {
        switch self {
        case .watered: "drop.fill"
        case .fertilized: "leaf.fill"
        }
    }
}

@Model
final class CareLog {
    @Attribute(.unique) var id: UUID
    var date: Date
    var kind: CareKind
    var plant: Plant?

    init(id: UUID = UUID(), date: Date = .now, kind: CareKind, plant: Plant? = nil) {
        self.id = id
        self.date = date
        self.kind = kind
        self.plant = plant
    }
}
