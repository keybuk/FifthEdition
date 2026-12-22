//
//  Entry+Homebrew+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Homebrew: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var homebrew = try applyingToName(change)
        if change.reaches(.entries) {
            homebrew.entries = try entries.applying(each: change.nested)
            if let movedTo {
                homebrew.movedTo = try movedTo.applying(change.nested)
            }
            homebrew.oldEntries = try oldEntries.applying(each: change.nested)
        }
        return homebrew
    }
}
