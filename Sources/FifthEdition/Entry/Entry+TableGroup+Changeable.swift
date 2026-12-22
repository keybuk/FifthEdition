//
//  Entry+TableGroup+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.TableGroup: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var tableGroup = try applyingToName(change)
        if change.reaches(.entries) {
            tableGroup.tables = try tables.applying(each: change.nested)
        }
        return tableGroup
    }
}
