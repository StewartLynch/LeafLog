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

enum PlantError: Error, CustomLocalizedStringResourceConvertible {
    case notFound
    case invalidInterval
    case nothingToChange
    
    var localizedStringResource: LocalizedStringResource {
        switch self {
        case .notFound:
            "I couldn't find that plant in Leaf Log"
        case .invalidInterval:
            "The watering interval has to be at least 1 day"
        case .nothingToChange:
            "That schedule doesn't change anything. Give a watering interval, a light level or notes."
        }
    }
}
