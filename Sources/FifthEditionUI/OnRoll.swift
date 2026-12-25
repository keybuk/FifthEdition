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
    /// Action that opens the URLs of links, which the modifier replaces for its own links.
    @Environment(\.openURL) private var openURL

    /// Tracks the location of the pointer, to give the location of a tap.
    @State private var pointer = PointerTracker()

    /// Action to perform with the roll tapped, and the location of the tap.
    let action: @MainActor (MarkupRoll, CGPoint?) -> Void

    /// Gives the content an action for links that performs the action for the link of a roll, and opens any other
    /// link as the surrounding view would.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content
            .environment(\.openURL, OpenURLAction { url in
                if let roll = MarkupRoll(url: url) {
                    action(roll, pointer.location)
                } else {
                    // Not `.systemAction`, which would pass over the action of a surrounding view, such as the one
                    // for another kind of link in the same text.
                    openURL(url)
                }
                return .handled
            })
            // A link's action is only given its URL, so the pointer is followed to know where a tap was made.
            .trackingPointer(with: pointer)
    }
}

public extension View {
    /// Sets the action to perform when a roll in the markup within this view is tapped.
    ///
    /// ``DefaultMarkupStyle`` gives the text of each roll a link, such as the bonus of an attack or the dice of its
    /// damage, which this modifier responds to. Links to anything else open as they would without the modifier,
    /// so it can be used along with ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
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
        modifier(OnRollModifier { roll, _ in action(roll) })
    }

    /// Sets the action to perform when a roll in the markup within this view is tapped, which is also passed the
    /// location of the tap.
    ///
    /// The location is in the coordinate space of this view, so a popover attached to the view can be anchored where
    /// the roll was tapped:
    /// ```swift
    /// CreatureEntries(creature: creature)
    ///     .onRoll { roll, location in
    ///         tapped = roll
    ///         anchor = location.map { .rect(.rect(CGRect(origin: $0, size: .zero))) } ?? .rect(.bounds)
    ///     }
    ///     .popover(item: $tapped, attachmentAnchor: anchor) { roll in
    ///         …
    ///     }
    /// ```
    ///
    /// - Parameter action: Action to perform, which is passed the roll tapped, and the location of the tap, or `nil`
    ///   if the pointer has not been over this view.
    func onRoll(perform action: @escaping @MainActor (MarkupRoll, CGPoint?) -> Void) -> some View {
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

#Preview("At the Tap") {
    @Previewable @State var anchor: PopoverAttachmentAnchor = .rect(.bounds)
    @Previewable @State var tapped: MarkupRoll?

    Text(markup: "{@atkr m} {@hit 5}, reach 5 ft. {@h}7 ({@damage 1d8 + 3}) Slashing damage.", style: .default)
        .padding()
        .onRoll { roll, location in
            anchor = location.map { .rect(.rect(CGRect(origin: $0, size: .zero))) } ?? .rect(.bounds)
            tapped = roll
        }
        .popover(item: $tapped, attachmentAnchor: anchor) { roll in
            Text(verbatim: String(describing: roll))
                .padding()
        }
}
