//
//  TaskTrackerApp.swift
//  TaskTracker
//
//  Created by Douglas Jasper on 2025-10-15.
//

import SwiftUI

@main
struct TaskTrackerApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
