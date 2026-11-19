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
struct SetCareScheduleIntent {
    static let title: LocalizedStringResource = "Set Care Schedule"
    static let description: IntentDescription = IntentDescription("Changes how often a plant is watered, how much light it gets, or its care notes. Only the values given are changed; everything else stays. Asks for confirmation before changing anything.",
    searchKeywords: ["schedule", "interval", "every", "light", "care", "notes"])
    
    @Parameter(title: "Plant", description: "The plant whose care schedule to change")
    var plant: PlantEntity
    
    @Parameter(title:"Schedule", description: "The new care schedule: how often to water in days, how much light, and notes. Include only what the person asked to change.")
    var schedule: CareSchedule
    
    @Dependency
    private var store: PlantStore
    
    func perform() async throws -> some ReturnsValue<PlantEntity> & ProvidesDialog {
        if let days = schedule.wateringIntervalDays, days < 1 {
            throw PlantError.invalidInterval
        }
        
        guard schedule.wateringIntervalDays != nil || schedule.light != nil || schedule.notes != nil else {
            throw PlantError.nothingToChange
        }
        
        try await requestConfirmation(dialog: "Change \(plant.name)'s care schedule? \(schedule.summary)")
        let updated = try await store.updateSchedule(plantID: plant.id, schedule: schedule)
        return .result(value: updated, dialog: "Updated \(updated.name)'s care schedule.")
        
    }
}
