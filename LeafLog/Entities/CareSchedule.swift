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

@AppEntity(.generable)
struct CareSchedule {
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Care Schedule"
    
    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "Care Schedule", subtitle: "\(summary)")
    }
    
    @Property(title: "Watering Interval", description: "How often to water the plant, in days, such as 7. Leave empty to keep the plant's current interval.")
    var wateringIntervalDays: Int?
    
    @Property(title: "Light", description: "How much light the plant should get: low, medium, bright. Leave empty to keep the plant's current light level.")
    var light: LightLevel?
    
    @Property(title: "Notes", description: "Care notes to save with the plant. Leave empty to keep the existing notes.")
    var notes: String?
    
    var summary: String {
        var parts: [String] = []
        if let wateringIntervalDays { parts.append("Water every \(wateringIntervalDays) days")}
        if let light { parts.append("\(light.label)")}
        if let notes {parts.append("Notes: \(notes)")}
        return parts.joined(separator: " • ")
    }
    
    init() {}
}
