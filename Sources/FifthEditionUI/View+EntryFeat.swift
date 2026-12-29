//
//  View+EntryFeat.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

extension EnvironmentValues {
    /// Provider of the views displaying feats that entries refer to, or `nil` when only their names are displayed.
    @SwiftUI.Entry var entryFeat: EntryContentProvider<Entry.RefFeat>?
}

public extension View {
    /// Sets the view that displays each feat that the entries within this view refer to.
    ///
    /// Some entries stand for a feat, but don't hold its text. This modifier provides the view that finds and
    /// displays it, which can be any view, for entries at any depth:
    /// ```swift
    /// EntryView(entries)
    ///     .entryFeat { reference in
    ///         if let feat = feats[reference.feat] {
    ///             EntryView(reference.printedEntry(for: feat))
    ///         }
    ///     }
    /// ```
    ///
    /// Without this modifier, the entry is displayed as the name of the feat, which is a link that performs the
    /// action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
    ///
    /// SwiftUI can't always tell that a closure hasn't changed, so the views may all be created again each time that
    /// the view using this modifier is updated. Use it high in the view hierarchy, away from state that changes often.
    ///
    /// The view can itself display entries that refer to feats, which use the same closure. Homebrew could have
    /// a feat that refers to itself, which the view must not display again without end.
    ///
    /// - Parameter content: Closure that creates the view, which is passed the entry to display.
    func entryFeat(@ViewBuilder content: @escaping @MainActor (Entry.RefFeat) -> some View) -> some View {
        environment(\.entryFeat, EntryContentProvider(content: content))
    }
}

#Preview {
    let feat = Feat(
        name: "Archery",
        source: "XPHB",
        entries: ["You gain a +2 bonus to attack rolls you make with Ranged weapons."],
    )

    EntryView("You gain the following feat.", .refFeat(.init("Archery|XPHB")))
        .entryFeat { reference in
            EntryView(reference.printedEntry(for: feat))
        }
        .tint(.statBlock)
        .padding()
}
