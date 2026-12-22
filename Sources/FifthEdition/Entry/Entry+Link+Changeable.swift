//
//  Entry+Link+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Link: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var link = try applyingToName(change)
        if change.changes(.entries) {
            link.entry = try entry.applying(change.nested)
        }
        return link
    }
}
