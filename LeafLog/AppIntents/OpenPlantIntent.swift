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

struct OpenPlantIntent: OpenIntent {
    static let title: LocalizedStringResource = "Open Plant"
    static let description: IntentDescription = IntentDescription("Opens a plant's detail screen in Leaf Log.")
    @Parameter(title: "Plant")
    var target: PlantEntity
    
    @Dependency
    private var navigation: NavigationModel
    
    func perform() async throws -> some IntentResult {
        await MainActor.run {
            navigation.requestedPlantID = target.id
        }
        return .result()
    }
}
