//
//  Entry+Common+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Common {
    /// Returns the entry object with a text change made to its name, when the change reaches it.
    /// - Parameter change: Change to make.
    /// - Returns: The entry object with its ``name`` changed.
    /// - Throws: ``CopyError`` when the change can't be made.
    func applyingToName(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.changes(.name), let name {
            value.name = try name.applying(change.nested)
        }
        return value
    }
}
