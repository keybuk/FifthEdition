//
//  RollPopover.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// Modifies a view so that a roll tapped in its markup is made in a popover.
private struct RollPopoverModifier: ViewModifier {
    /// Opens this popover once any other has closed.
    @Environment(PopoverQueue.self) private var popovers

    /// Where the popover is attached, which is where the roll was tapped.
    @State private var anchor: PopoverAttachmentAnchor = .rect(.bounds)

    /// Roll that was tapped, or `nil` when there is no popover.
    @State private var tapped: MarkupRoll?

    /// Returns the dice to roll, or `nil` if there are none for the roll.
    let dice: (MarkupRoll) -> Dice?

    /// Gives the content an action for rolls that shows the popover.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content
            .onRoll { roll, location in
                guard dice(roll) != nil else { return }
                popovers.open {
                    anchor = if let location {
                        .rect(.rect(CGRect(origin: location, size: .zero)))
                    } else {
                        .rect(.bounds)
                    }
                    tapped = roll
                }
            }
            .popover(item: $tapped, attachmentAnchor: anchor) { roll in
                if let dice = dice(roll) {
                    DiceView(dice, value: value(of: roll))
                        .frame(minWidth: 200)
                        .padding()
                        .presentationCompactAdaptation(.popover)
                        .onAppear { popovers.didOpen() }
                        .onDisappear { popovers.didClose() }
                }
            }
    }

    /// Returns the value to begin with, before the dice are rolled.
    /// - Parameter roll: Roll that was tapped.
    /// - Returns: `nil` to begin with the average of the dice.
    private func value(of roll: MarkupRoll) -> Int? {
        if case let .hitPoints(_, given) = roll { given } else { nil }
    }
}

extension View {
    /// Makes the rolls tapped in the markup within this view in a popover.
    /// - Parameter dice: Returns the dice for a roll, or `nil` to ignore it.
    /// - Returns: Modified view.
    func rollPopover(dice: @escaping (MarkupRoll) -> Dice?) -> some View {
        modifier(RollPopoverModifier(dice: dice))
    }
}

#Preview {
    let creature = Creature(name: "Aboleth", source: "XMM", hitPoints: "20d10 + 40")

    CreatureStats(creature: creature)
        .rollPopover(dice: creature.dice(for:))
        .padding()
        .environment(PopoverQueue())
}
