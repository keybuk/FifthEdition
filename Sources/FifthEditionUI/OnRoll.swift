//
//  OnRoll.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

/// Modifies a view so that an action is performed when a roll in its markup is tapped.
private struct OnRollModifier: ViewModifier {
    @Environment(\.openURL) private var openURL

    /// Action to perform with the roll tapped.
    let action: @MainActor (MarkupRoll) -> Void

    /// Gives the content an action for links that performs the action for the link of a roll, and opens any other
    /// link as the surrounding view would.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content.environment(\.openURL, OpenURLAction { url in
            if let roll = MarkupRoll(url: url) {
                action(roll)
            } else {
                // Not `.systemAction`, which would pass over the action of a surrounding view, such as the one
                // for another kind of link in the same text
                openURL(url)
            }
            return .handled
        })
    }
}

public extension View {
    /// Sets the action to perform when a roll in the markup within this view is tapped.
    ///
    /// ``DefaultMarkupStyle`` gives the text of each roll a link, such as the bonus of an attack or the dice of its
    /// damage, which this modifier responds to. Links to anything else open as they would without the modifier,
    /// so it can be used along with ``SwiftUICore/View/onOpenReference(perform:)``.
    /// ```swift
    /// CreatureEntries(creature: creature)
    ///     .onRoll { roll in
    ///         if case let .damage(.dice(dice), _, _) = roll {
    ///             total = dice.roll()
    ///         }
    ///     }
    /// ```
    ///
    /// - Parameter action: Action to perform, which is passed the roll tapped.
    func onRoll(perform action: @escaping @MainActor (MarkupRoll) -> Void) -> some View {
        modifier(OnRollModifier(action: action))
    }
}

#Preview {
    @Previewable @State var tapped: MarkupRoll?

    Text(markup: "{@atkr m} {@hit 5}, reach 5 ft. {@h}7 ({@damage 1d8 + 3}) Slashing damage.", style: .default)
        .padding()
        .onRoll { tapped = $0 }
        .popover(item: $tapped) { roll in
            Text(verbatim: String(describing: roll))
                .padding()
        }
}

#Preview("With References") {
    @Previewable @State var opened: MarkupReference?
    @Previewable @State var tapped: MarkupRoll?

    Text(markup: "{@atkr m} {@hit 5}, reach 5 ft. {@h}7 ({@damage 1d8 + 3}) Slashing damage. "
        + "The target is {@condition poisoned|XPHB}.",
        style: .default)
        .padding()
        .onRoll { tapped = $0 }
        .onOpenReference { opened = $0 }
        .popover(item: $tapped) { roll in
            Text(verbatim: String(describing: roll))
                .padding()
        }
        .popover(item: $opened) { reference in
            Text(verbatim: String(describing: reference))
                .padding()
        }
}
