//
//  OnOpenReference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

/// Modifies a view so that an action is performed when a reference in its markup is tapped.
private struct OnOpenReferenceModifier: ViewModifier {
    /// Action that opens the URLs of links, which the modifier replaces for its own links.
    @Environment(\.openURL) private var openURL

    /// Tracks the location of the pointer, to give the location of a tap.
    @State private var pointer = PointerTracker()

    /// Action to perform with the reference tapped, and the location of the tap.
    let action: @MainActor (MarkupReference, CGPoint?) -> Void

    /// Gives the content an action for links that performs the action for the link of a reference, and opens any
    /// other link as the surrounding view would.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content
            .environment(\.openURL, OpenURLAction { url in
                if let reference = MarkupReference(url: url) {
                    action(reference, pointer.location)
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
    /// Sets the action to perform when a reference in the markup within this view is tapped.
    ///
    /// ``DefaultMarkupStyle`` gives the text of each reference a link, which this modifier responds to. Links to
    /// anything else open as they would without the modifier.
    /// ```swift
    /// EntryView(entries)
    ///     .onOpenReference { reference in
    ///         if case let .content(.spell, name, source) = reference {
    ///             showSpell(name: name, source: source)
    ///         }
    ///     }
    /// ```
    ///
    /// - Parameter action: Action to perform, which is passed the reference tapped.
    func onOpenReference(perform action: @escaping @MainActor (MarkupReference) -> Void) -> some View {
        modifier(OnOpenReferenceModifier { reference, _ in action(reference) })
    }

    /// Sets the action to perform when a reference in the markup within this view is tapped, which is also passed
    /// the location of the tap.
    ///
    /// The location is in the coordinate space of this view, so a popover attached to the view can be anchored where
    /// the reference was tapped:
    /// ```swift
    /// EntryView(entries)
    ///     .onOpenReference { reference, location in
    ///         opened = reference
    ///         anchor = location.map { .rect(.rect(CGRect(origin: $0, size: .zero))) } ?? .rect(.bounds)
    ///     }
    ///     .popover(item: $opened, attachmentAnchor: anchor) { reference in
    ///         …
    ///     }
    /// ```
    ///
    /// - Parameter action: Action to perform, which is passed the reference tapped, and the location of the tap, or
    ///   `nil` if the pointer has not been over this view.
    func onOpenReference(perform action: @escaping @MainActor (MarkupReference, CGPoint?) -> Void) -> some View {
        modifier(OnOpenReferenceModifier(action: action))
    }
}

#Preview {
    @Previewable @State var opened: MarkupReference?

    Text(markup: "The mage casts {@spell fireball|XPHB}, then drinks a {@item potion of healing|XDMG}. "
        + "See also {@link the website|https://5e.tools}.",
        style: .default)
        .padding()
        .onOpenReference { opened = $0 }
        .popover(item: $opened) { reference in
            Text(verbatim: String(describing: reference))
                .padding()
        }
}

#Preview("At the Tap") {
    @Previewable @State var anchor: PopoverAttachmentAnchor = .rect(.bounds)
    @Previewable @State var opened: MarkupReference?

    Text(markup: "The mage casts {@spell fireball|XPHB}, then drinks a {@item potion of healing|XDMG}.",
         style: .default)
        .padding()
        .onOpenReference { reference, location in
            anchor = location.map { .rect(.rect(CGRect(origin: $0, size: .zero))) } ?? .rect(.bounds)
            opened = reference
        }
        .popover(item: $opened, attachmentAnchor: anchor) { reference in
            Text(verbatim: String(describing: reference))
                .padding()
        }
}
