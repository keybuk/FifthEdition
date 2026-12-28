//
//  View+EntryStatblock.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

extension EnvironmentValues {
    /// Provider of the views displaying the content of statblocks, or `nil` when only their names are displayed.
    @SwiftUI.Entry var entryStatblock: EntryContentProvider<Entry.Statblock>?
}

public extension View {
    /// Sets the view that displays the content of each statblock within this view.
    ///
    /// The entries of the books say which content has its statblock at a place in the text, but don't hold the content
    /// itself. This modifier provides the view that finds and displays it, which can be any view, for statblocks at
    /// any depth within the entries:
    /// ```swift
    /// EntryView(entries)
    ///     .entryStatblock { statblock in
    ///         if let reference = statblock.reference {
    ///             ReferencedContentView(reference)
    ///         }
    ///     }
    /// ```
    ///
    /// The view is displayed in a frame, which doesn't have a heading, so the view should begin with the name of the
    /// content. Descriptive text is part of the text around it, so it doesn't have a frame. The content of a
    /// statblock that is collapsed is only created once it is opened.
    ///
    /// Without this modifier, a statblock is displayed as its name, which is a link that performs the action set by
    /// ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
    ///
    /// A few entries do hold the content of their statblock. Those are displayed by the library's own views, in the
    /// same frame, and don't need this modifier.
    ///
    /// SwiftUI can't always tell that a closure hasn't changed, so the views of all of the statblocks may be created
    /// again each time that the view using this modifier is updated. Use it high in the view hierarchy, away from state
    /// that changes often, and find the content within the view returned rather than in the closure.
    ///
    /// The view can itself display entries with statblocks, which use the same closure. Homebrew could have a
    /// statblock within its own content, which the view must not display again without end.
    ///
    /// - Parameter content: Closure that creates the view, which is passed the statblock to display.
    func entryStatblock(@ViewBuilder content: @escaping @MainActor (Entry.Statblock) -> some View) -> some View {
        environment(\.entryStatblock, EntryContentProvider(content: content))
    }
}
