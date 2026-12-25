//
//  EntryContentProvider.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import SwiftUI

/// Provider of the views for one kind of entry, whose content only the app has.
///
/// This holds the closure given to a modifier such as ``SwiftUICore/View/entryImage(content:)`` in the environment.
struct EntryContentProvider<Value>: Sendable {
    /// Closure that creates the view.
    private let content: @MainActor (Value) -> AnyView

    /// Creates a provider.
    /// - Parameter content: Closure that creates the view, which is passed the entry to display.
    init(@ViewBuilder content: @escaping @MainActor (Value) -> some View) {
        self.content = { AnyView(content($0)) }
    }

    /// Returns the view that displays the content of an entry.
    /// - Parameter value: Entry to display.
    @MainActor
    func callAsFunction(_ value: Value) -> AnyView {
        content(value)
    }
}
