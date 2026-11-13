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

@main
struct LeafLogApp: App {
    let container: ModelContainer

    init() {
        let schema = Schema([Room.self, Plant.self, CareLog.self])
        do {
            container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema)])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
        SeedData.seedIfNeeded(in: container.mainContext)
        let store = PlantStore(modelContainer: container)
        AppDependencyManager.shared.add(dependency: store)
    }

    var body: some Scene {
        WindowGroup {
            PlantListView()
        }
        .modelContainer(container)
    }
}
