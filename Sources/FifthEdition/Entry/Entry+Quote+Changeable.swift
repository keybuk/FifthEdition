//
//  Entry+Quote+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Quote: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var quote = try applyingToName(change)
        if change.reaches(.entries) {
            quote.entries = try entries.applying(each: change.nested)
            quote.by = try by.applying(each: change.nested)
            if let from {
                quote.from = try from.applying(change.nested)
            }
        }
        return quote
    }
}
