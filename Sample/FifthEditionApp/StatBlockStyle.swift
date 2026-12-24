//
//  StatBlockStyle.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// Modifies a stat block so that its rolls can be made, in the color used by the books of its edition.
private struct StatBlockStyleModifier: ViewModifier {
    /// Edition whose books use the color.
    let edition: Edition

    /// Returns the dice to roll, or `nil` if there are none for the roll.
    let dice: (MarkupRoll) -> Dice?

    /// Gives the content the color and an action for rolls.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content
            .rollPopover(dice: dice)
            .tint(tint)
    }

    /// Color used for stat blocks by the books of the edition.
    private var tint: Color {
        switch edition {
        case .legacy: .legacyStatBlock
        case .modern: .statBlock
        }
    }
}

extension View {
    /// Displays this view as a stat block, with rolls that can be made.
    /// - Parameters:
    ///   - edition: Edition whose books' color to use.
    ///   - dice: Returns the dice for a roll, or `nil` to ignore it.
    /// - Returns: Modified view.
    func statBlockStyle(edition: Edition, dice: @escaping (MarkupRoll) -> Dice? = { $0.dice }) -> some View {
        modifier(StatBlockStyleModifier(edition: edition, dice: dice))
    }
}

#Preview {
    Text(markup: "The target takes {@damage 2d6} fire damage.", style: .default)
        .statBlockStyle(edition: .legacy)
        .padding()
        .environment(PopoverQueue())
}
