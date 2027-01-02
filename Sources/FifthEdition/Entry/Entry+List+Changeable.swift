//
//  Entry+List+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.List: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var list = try applyingToName(change)
        if change.changes(.entries) || change.changes(.items) {
            list.items = try items.applying(each: change.nested)
        }
        return list
    }
}
