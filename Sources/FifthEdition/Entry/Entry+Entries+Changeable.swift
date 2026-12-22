//
//  Entry+Entries+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Entries: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = try applyingToName(change)
        if change.reaches(.entries) {
            value.entries = try entries.applying(each: change.nested)
        }
        return value
    }
}
