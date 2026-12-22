//
//  Array+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Array where Element: Changeable {
    /// Returns the array with the same change made to each element.
    /// - Parameter change: Change to make to each element.
    /// - Returns: The array of changed elements.
    /// - Throws: ``CopyError`` when the change can't be made to an element.
    func applying(each change: Element.Change) throws(CopyError) -> Self {
        try map { element throws(CopyError) in try element.applying(change) }
    }
}
