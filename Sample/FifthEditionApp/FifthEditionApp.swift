//
//  FifthEditionApp.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import SwiftUI

/// Sample app that browses the 5etools data using FifthEdition and FifthEditionUI.
@main
struct FifthEditionApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .commands {
            OpenCommands()
        }
    }
}
