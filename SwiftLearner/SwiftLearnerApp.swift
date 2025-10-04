//
//  SwiftLearnerApp.swift
//  SwiftLearner
//
//  Created by MacBook Pro on 04/10/2025.
//

import SwiftUI

@main
struct SwiftLearnerApp: App {
    @StateObject private var store = TaskStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}

