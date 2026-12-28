//
//  EntryRow.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Foundation

/// Part of a chapter that is displayed separately from the rest of it.
///
/// A chapter is one entry that holds thousands of others, so displaying it as one view would create all of them before
/// any could be seen. Dividing it into rows lets a lazy stack create only those on the screen.
///
/// Each section or block is a row for its heading, followed by the rows of its entries. Any other entry is one row.
struct EntryRow: Equatable, Hashable, Identifiable, Sendable {
    /// Depth to display the entry at.
    let depth: EntryDepth

    /// Entry to display.
    ///
    /// The row for a heading is its section or block without the entries that have rows of their own.
    let entry: Entry

    /// Index path of the entry in the chapter, as returned by `Entry.indexPath(ofSection:index:)`.
    let id: IndexPath

    /// Returns the rows of an entry.
    /// - Parameters:
    ///   - entry: Entry to divide into rows.
    ///   - depth: Depth of the entry, when it doesn't have one of its own.
    ///   - indexPath: Index path of the entry in the chapter.
    static func rows(of entry: Entry, depth: EntryDepth = .title, at indexPath: IndexPath = []) -> [Self] {
        let blockEntries = entry.blockEntries
        guard !blockEntries.isEmpty else { return [Self(depth: depth, entry: entry, id: indexPath)] }

        // A heading that runs in to the first entry has that in its row.
        let depth = if case .section = entry { EntryDepth.section } else { depth }
        let heading = entry.headingRow(at: depth)
        let headingRows = if let heading { [Self(depth: depth, entry: heading, id: indexPath)] } else { [Self]() }

        return blockEntries.enumerated()
            .dropFirst(heading?.blockEntries.count ?? 0)
            .reduce(into: headingRows) { rows, item in
                rows += Self.rows(of: item.element, depth: depth.next, at: indexPath.appending(item.offset))
            }
    }
}

private extension Entry {
    /// Returns the row for the heading of a section or block.
    /// - Parameter depth: Depth of the section or block.
    /// - Returns: The section or block with only the entry that its heading runs in to, if any, or `nil` when it
    ///   doesn't have a heading.
    func headingRow(at depth: EntryDepth) -> Self? {
        switch self {
        case var .section(block) where block.name != nil:
            block.entries = []
            return .section(block)
        case var .entries(block) where block.name != nil:
            block.entries = depth < .inline ? [] : Array(block.entries.prefix(1).filter(\.isText))
            return .entries(block)
        default:
            return nil
        }
    }
}
