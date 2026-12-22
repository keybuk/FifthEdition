//
//  Entry+Wrapper+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Wrapper: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var wrapper = try applyingToName(change)
        if change.changes(.entries) {
            if let wrapped {
                wrapper.wrapped = try wrapped.applying(change.nested)
            }
            wrapper.wrappeds = try wrappeds.applying(each: change.nested)
        }
        return wrapper
    }
}
