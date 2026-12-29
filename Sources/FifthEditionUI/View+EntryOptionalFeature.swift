//
//  View+EntryOptionalFeature.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

extension EnvironmentValues {
    /// Provider of the views displaying optional features that entries refer to, or `nil` when only their names are
    /// displayed.
    @SwiftUI.Entry var entryOptionalFeature: EntryContentProvider<Entry.RefOptionalFeature>?
}

public extension View {
    /// Sets the view that displays each optional feature that the entries within this view refer to.
    ///
    /// Some entries stand for an optional feature, but don't hold its text. This modifier provides the view that finds
    /// and displays it, which can be any view, for entries at any depth:
    /// ```swift
    /// EntryView(entries)
    ///     .entryOptionalFeature { reference in
    ///         if let feature = optionalFeatures[reference.optionalFeature] {
    ///             EntryView(reference.printedEntry(for: feature))
    ///         }
    ///     }
    /// ```
    ///
    /// Without this modifier, the entry is displayed as the name of the optional feature, which is a link that performs
    /// the action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
    ///
    /// SwiftUI can't always tell that a closure hasn't changed, so the views may all be created again each time that
    /// the view using this modifier is updated. Use it high in the view hierarchy, away from state that changes often.
    ///
    /// The view can itself display entries that refer to optional features, which use the same closure. Homebrew could
    /// have an optional feature that refers to itself, which the view must not display again without end.
    ///
    /// - Parameter content: Closure that creates the view, which is passed the entry to display.
    func entryOptionalFeature(@ViewBuilder content: @escaping @MainActor (Entry.RefOptionalFeature) -> some View)
        -> some View
    {
        environment(\.entryOptionalFeature, EntryContentProvider(content: content))
    }
}

#Preview {
    let feature = OptionalFeature(
        name: "Archery",
        source: "PHB",
        entries: ["You gain a +2 bonus to attack rolls you make with ranged weapons."],
    )

    EntryView("You gain the following feature.", .refOptionalFeature(.init("Archery|PHB")))
        .entryOptionalFeature { reference in
            EntryView(reference.printedEntry(for: feature))
        }
        .tint(.statBlock)
        .padding()
}
