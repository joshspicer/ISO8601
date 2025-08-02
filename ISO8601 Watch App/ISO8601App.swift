//
//  ISO8601App.swift
//  ISO8601 Watch App
//
//  Created by Josh Spicer on 8/2/25.
//

import SwiftUI
import ClockKit

@main
struct ISO8601_Watch_AppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
    
    init() {
        // Register the complication data source
        CLKComplicationServer.sharedInstance().activeComplications?.forEach { complication in
            CLKComplicationServer.sharedInstance().reloadTimeline(for: complication)
        }
    }
}
