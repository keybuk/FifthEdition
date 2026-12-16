//
//  EntryDepth.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import SwiftUI

/// Depth of an entry within the entries that contain it.
///
/// The depth of an entry decides how its heading is displayed. Each block of entries displays its own entries one
/// level deeper, until the headings run in to the text.
///
/// Views that display the entries of something set the depth of its first level with
/// ``SwiftUICore/View/entryDepth(_:)``. The text of a stat block or a spell starts at ``inline``:
/// ```swift
/// EntryView(spell.entries)
///     .entryDepth(.inline)
/// ```
public enum EntryDepth: Int, CaseIterable, Sendable {
    /// Section of a book, with the largest heading.
    case section = -1

    /// Titled block of entries, with a heading on its own line.
    case title

    /// Titled block of entries within another, with a smaller heading on its own line.
    case subtitle

    /// Block of entries with a heading that runs in to its first paragraph.
    case inline

    /// Depth of the entries within a block at this depth.
    public var next: Self {
        Self(rawValue: rawValue + 1) ?? .inline
    }
}

extension EntryDepth: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public extension EnvironmentValues {
    /// Depth of the entries displayed within the view.
    @SwiftUI.Entry var entryDepth: EntryDepth = .title
}

public extension View {
    /// Sets the depth of the entries displayed within this view.
    /// - Parameter depth: Depth of the first level of entries.
    func entryDepth(_ depth: EntryDepth) -> some View {
        environment(\.entryDepth, depth)
    }
}
