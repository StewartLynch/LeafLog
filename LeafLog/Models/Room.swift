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

@Model
final class Room {
    /// Stable identifier. Minted once and persisted so App Intents entities
    /// built on this id resolve the same room on every launch.
    @Attribute(.unique) var id: UUID
    var name: String
    var symbolName: String

    /// Deleting a room keeps its plants; they simply become unassigned.
    @Relationship(deleteRule: .nullify, inverse: \Plant.room)
    var plants: [Plant] = []

    init(id: UUID = UUID(), name: String, symbolName: String = "house") {
        self.id = id
        self.name = name
        self.symbolName = symbolName
    }
}
