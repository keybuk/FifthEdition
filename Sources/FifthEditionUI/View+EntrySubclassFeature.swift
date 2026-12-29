//
//  View+EntrySubclassFeature.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

extension EnvironmentValues {
    /// Provider of the views displaying subclass features that entries refer to, or `nil` when only their names are
    /// displayed.
    @SwiftUI.Entry var entrySubclassFeature: EntryContentProvider<Entry.RefSubclassFeature>?
}

public extension View {
    /// Sets the view that displays each subclass feature that the entries within this view refer to.
    ///
    /// Some entries stand for a subclass feature, but don't hold its text. This modifier provides the view that finds
    /// and displays it, which can be any view, for entries at any depth:
    /// ```swift
    /// EntryView(entries)
    ///     .entrySubclassFeature { reference in
    ///         if let feature = subclassFeatures[reference.subclassFeature] {
    ///             EntryView(reference.printedEntry(for: feature))
    ///         }
    ///     }
    /// ```
    ///
    /// Without this modifier, the entry is displayed as the name of the subclass feature, which is a link that performs
    /// the action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
    ///
    /// SwiftUI can't always tell that a closure hasn't changed, so the views may all be created again each time that
    /// the view using this modifier is updated. Use it high in the view hierarchy, away from state that changes often.
    ///
    /// The view can itself display entries that refer to subclass features, which use the same closure. Homebrew could
    /// have a subclass feature that refers to itself, which the view must not display again without end.
    ///
    /// - Parameter content: Closure that creates the view, which is passed the entry to display.
    func entrySubclassFeature(@ViewBuilder content: @escaping @MainActor (Entry.RefSubclassFeature) -> some View)
        -> some View
    {
        environment(\.entrySubclassFeature, EntryContentProvider(content: content))
    }
}

#Preview {
    let feature = SubclassFeature(
        name: "Frenzy",
        source: "XPHB",
        subclass: "Berserker|Barbarian|XPHB|XPHB",
        level: 3,
        entries: ["You deal extra damage to the first target you hit on your turn."],
    )

    EntryView("You gain the following feature.", .refSubclassFeature(.init("Frenzy|Barbarian|XPHB|Berserker|XPHB|3")))
        .entrySubclassFeature { reference in
            EntryView(reference.printedEntry(for: feature))
        }
        .tint(.statBlock)
        .padding()
}
