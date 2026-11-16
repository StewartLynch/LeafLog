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
struct WaterPlantIntent {
    static let title: LocalizedStringResource = "Water Plant"
    static let description: IntentDescription = IntentDescription("Records that a plant was watered today in Leaf Log and return the plant with its new next-watering date.",
    searchKeywords: ["water", "watered", "hydrate", "irrigate"])
    
    @Parameter(title: "Plant", description: "The plant that was watered")
    var plant: PlantEntity
    @Dependency
    private var store: PlantStore
    
    func perform() async throws -> some ReturnsValue<PlantEntity> {
        let updated = try await store.water(plantID: plant.id)
        return .result(value: updated)
    }
}
