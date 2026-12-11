//
//  targetiOSJobApp.swift
//  targetiOSJob
//
//  Created by Harish Upadhyay on 07/12/26.
//

import SwiftUI

@main
struct targetiOSJobApp: App {
    @StateObject private var coordinator: PlayHistoryCoordinator
    @StateObject private var themeStore: ThemeStore

    init() {
        let eventDispatcher = EventDispatcher<MusicEvent>()
        _coordinator = StateObject(
            wrappedValue: PlayHistoryCoordinator(eventDispatcher: eventDispatcher)
        )
        _themeStore = StateObject(wrappedValue: ThemeStore())
    }

    var body: some Scene {
        WindowGroup {
            ContentView(coordinator: coordinator, themeStore: themeStore)
        }
    }
}
