//
//  FifthEditionApp.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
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
                .entryClassFeature { ReferencedEntryView(.refClassFeature($0)) }
                .entryFeat { ReferencedEntryView(.refFeat($0)) }
                .entryOptionalFeature { ReferencedEntryView(.refOptionalFeature($0)) }
                .entrySubclassFeature { ReferencedEntryView(.refSubclassFeature($0)) }
        }
        .commands {
            OpenCommands()
        }

        // An image that is already open has its window brought to the front.
        WindowGroup("Image", for: Entry.Image.self) { $image in
            if let image {
                NavigationStack {
                    ImageDetail(image)
                }
            }
        }
        // Without an image there is nothing for a new window to show, so it has no command in the File menu.
        .commandsRemoved()
        .defaultSize(width: 900, height: 700)
    }
}
