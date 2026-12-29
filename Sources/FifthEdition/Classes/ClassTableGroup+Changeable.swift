//
//  ClassTableGroup+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension ClassTableGroup: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed columns.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.changes(.columnLabels) {
            for index in columns.indices {
                try value.columns[index].apply(change.nested)
            }
        }
        return value
    }
}

extension ClassTableGroup: TextChangeable {}
