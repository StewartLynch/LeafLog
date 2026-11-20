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

@AppIntent(.tool)
struct DeleteAppIntent {
    static let title: LocalizedStringResource = "Delete Plant"
    static let description: IntentDescription = IntentDescription("Permanently deletes a plant and its care log from Leaf Log. Asks for confirmation first.  This can't be undone.",
    searchKeywords: ["delete", "remove", "discared", "plant"])
    
    @Parameter(title: "Plant", description: "The plant to delete")
    var plant: PlantEntity
    
    @Dependency
    private var store: PlantStore
    
    func perform() async throws -> some ProvidesDialog {
        try await requestConfirmation(dialog: "Delete \(plant.name)? This also deletes its care log and can't be undone.")
        try await store.deletePlant(plantID: plant.id)
        return .result(dialog: "Deleted \(plant.name)")
    }
}
