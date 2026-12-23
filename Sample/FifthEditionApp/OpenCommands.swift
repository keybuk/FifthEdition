//
//  OpenCommands.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import SwiftUI

/// Menu command that shows the Open dialog of the focused window.
struct OpenCommands: Commands {
    /// Whether the Open dialog of the focused window is shown, or `nil` when it can't be.
    @FocusedBinding(\.isOpening) private var isOpening

    var body: some Commands {
        CommandGroup(after: .newItem) {
            Button("Open…") {
                isOpening = true
            }
            .keyboardShortcut("o")
            .disabled(isOpening == nil)
        }
    }
}

extension FocusedValues {
    /// Whether the Open dialog of the focused window is shown.
    @SwiftUI.Entry var isOpening: Binding<Bool>?
}
