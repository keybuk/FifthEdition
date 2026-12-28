//
//  FifthEditionApp.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEditionUI
import SwiftUI

/// Sample app that browses the 5etools data using FifthEdition and FifthEditionUI.
@main
struct FifthEditionApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                // Set once here, away from state that changes, so that the views aren't created again each time it
                // does.
                .entryImage { LibraryImage($0) }
                .entryStatblock { ReferencedContentView($0.reference) }
        }
        .commands {
            OpenCommands()
        }
    }
}
