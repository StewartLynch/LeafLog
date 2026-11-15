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
import SwiftUI
import SwiftData

@main
struct LeafLogApp: App {
    let container: ModelContainer
    let navigation: NavigationModel
    init() {
        let schema = Schema([Room.self, Plant.self, CareLog.self])
        do {
            container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema)])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
        SeedData.seedIfNeeded(in: container.mainContext)
        let store = PlantStore(modelContainer: container)
        let navigation = NavigationModel()
        self.navigation = navigation
        AppDependencyManager.shared.add(dependency: navigation)
        AppDependencyManager.shared.add(dependency: store)
        Task {
            do {
                try await store.syncSpotlightIndex()
            } catch {
                print("Could not index plants: \(error)")
            }
            
            for await _ in NotificationCenter.default.notifications(named: ModelContext.didSave) {
                do {
                    try await store.syncSpotlightIndex()
                } catch {
                    print("Could not index plants: \(error)")
                }
            }
        }
    }

    var body: some Scene {
        WindowGroup {
            PlantListView()
                .environment(navigation)
        }
        .modelContainer(container)
    }
}
