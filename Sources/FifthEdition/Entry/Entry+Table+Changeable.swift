//
//  Entry+Table+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Table: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var table = try applyingToName(change)
        if let caption, change.changes(.caption) || change.changes(.entries) {
            table.caption = try caption.applying(change.nested)
        }
        if change.changes(.entries) {
            table.intro = try intro.applying(each: change.nested)
            table.outro = try outro.applying(each: change.nested)
            table.colLabels = try colLabels.applying(each: change.nested)
            table.colLabelRows = try colLabelRows.map { labels throws(CopyError) in
                try labels.applying(each: change.nested)
            }
            table.rowLabels = try rowLabels.applying(each: change.nested)
            table.rows = try rows.applying(each: change.nested)
            table.footnotes = try footnotes.applying(each: change.nested)
        }
        return table
    }
}

extension Entry.Table.Cell: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var cell = try applyingToName(change)
        if change.changes(.entries), let entry {
            cell.entry = try entry.applying(change.nested)
        }
        return cell
    }
}

extension Entry.Table.HeaderCell: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var headerCell = try applyingToName(change)
        if change.changes(.entries) {
            headerCell.entry = try entry.applying(change.nested)
        }
        return headerCell
    }
}

extension Entry.Table.Label: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        switch self {
        case let .string(string): try .string(string.applying(change))
        case let .header(header): try .header(header.applying(change))
        }
    }
}

extension Entry.Table.Row: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var row = try applyingToName(change)
        if change.changes(.entries) {
            row.row = try self.row.applying(each: change.nested)
        }
        return row
    }
}

extension Entry.Table.RowItem: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        switch self {
        case let .cells(cells): try .cells(cells.applying(each: change))
        case let .row(row): try .row(row.applying(change))
        }
    }
}
