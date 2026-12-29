//
//  View+EntryClassFeature.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

extension EnvironmentValues {
    /// Provider of the views displaying class features that entries refer to, or `nil` when only their names are
    /// displayed.
    @SwiftUI.Entry var entryClassFeature: EntryContentProvider<Entry.RefClassFeature>?
}

public extension View {
    /// Sets the view that displays each class feature that the entries within this view refer to.
    ///
    /// Some entries stand for a class feature, but don't hold its text. This modifier provides the view that finds and
    /// displays it, which can be any view, for entries at any depth:
    /// ```swift
    /// EntryView(entries)
    ///     .entryClassFeature { reference in
    ///         if let feature = classFeatures[reference.classFeature] {
    ///             EntryView(reference.printedEntry(for: feature))
    ///         }
    ///     }
    /// ```
    ///
    /// Without this modifier, the entry is displayed as the name of the class feature, which is a link that performs
    /// the action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
    ///
    /// SwiftUI can't always tell that a closure hasn't changed, so the views may all be created again each time that
    /// the view using this modifier is updated. Use it high in the view hierarchy, away from state that changes often.
    ///
    /// The view can itself display entries that refer to class features, which use the same closure. Homebrew could
    /// have a class feature that refers to itself, which the view must not display again without end.
    ///
    /// - Parameter content: Closure that creates the view, which is passed the entry to display.
    func entryClassFeature(@ViewBuilder content: @escaping @MainActor (Entry.RefClassFeature) -> some View)
        -> some View
    {
        environment(\.entryClassFeature, EntryContentProvider(content: content))
    }
}

#Preview {
    let feature = ClassFeature(
        name: "Rage Damage",
        source: "XPHB",
        characterClass: "Barbarian|XPHB",
        level: 1,
        entries: ["You gain a bonus to the damage of an attack made with Strength."],
    )

    EntryView("You gain the following feature.", .refClassFeature(.init("Rage Damage|Barbarian|XPHB|1")))
        .entryClassFeature { reference in
            EntryView(reference.printedEntry(for: feature))
        }
        .tint(.statBlock)
        .padding()
}
