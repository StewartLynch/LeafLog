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

/// Preview trait that gives a preview an in-memory container filled with mock data.
///
/// Usage: `#Preview(traits: .plantData) { ... }`
struct PlantPreview: PreviewModifier {
    static func makeSharedContext() async throws -> ModelContainer {
        let schema = Schema([Room.self, Plant.self, CareLog.self])
        let container = try ModelContainer(
            for: schema,
            configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)]
        )
        await MainActor.run {
            SeedData.seedIfNeeded(in: container.mainContext)
        }
        return container
    }

    func body(content: Content, context: ModelContainer) -> some View {
        content
            .modelContainer(context)
            .environment(NavigationModel())
    }
}

/// Preview modifier with an empty in-memory container, for empty-state previews.
struct EmptyPlantPreview: PreviewModifier {
    static func makeSharedContext() async throws -> ModelContainer {
        let schema = Schema([Room.self, Plant.self, CareLog.self])
        return try ModelContainer(
            for: schema,
            configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)]
        )
    }

    func body(content: Content, context: ModelContainer) -> some View {
        content
            .modelContainer(context)
            .environment(NavigationModel())
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    /// In-memory container pre-filled with mock rooms, plants and care logs.
    static var plantData: Self { .modifier(PlantPreview()) }

    /// In-memory container with no data.
    static var emptyPlantData: Self { .modifier(EmptyPlantPreview()) }
}
