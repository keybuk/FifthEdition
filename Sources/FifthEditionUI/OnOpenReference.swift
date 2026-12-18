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
    @Environment(\.openURL) private var openURL

    /// Action to perform with the reference tapped.
    let action: @MainActor (MarkupReference) -> Void

    /// Gives the content an action for links that performs the action for the link of a reference, and opens any
    /// other link as the surrounding view would.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content.environment(\.openURL, OpenURLAction { url in
            if let reference = MarkupReference(url: url) {
                action(reference)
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
