//
//  CrateApp.swift
//  Crate
//
//  Created by Esteban Urieta on 12/9/26.
//

import SwiftUI
import SwiftData

@main
struct CrateApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: MusicItem.self) // persistent storage
    }
}
