//
//  ListChange+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension ListChange: Changeable where Element: TextChangeable, Element.Change: TextChangeable {
    /// Returns the value with a change made.
    ///
    /// A change to the text of a list change reaches the items it adds and the changes it makes to items, so that
    /// variables a copy writes in either are filled.
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed description.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        switch self {
        case let .append(items, ifMissing):
            try .append(items.applyingText(change), ifMissing: ifMissing)
        case let .change(target, elementChange):
            try .change(target, elementChange.applying(change))
        case let .each(elementChange):
            try .each(elementChange.applying(change))
        case let .insert(items, index):
            try .insert(items.applyingText(change), at: index)
        case let .remove(items, force):
            try .remove(items.applyingText(change), force: force)
        case .removeAll, .removeNamed, .rename:
            self
        case let .replace(target, items, orAppend):
            try .replace(target, with: items.applyingText(change), orAppend: orAppend)
        case let .replaceAll(items):
            try .replaceAll(with: items.applyingText(change))
        }
    }
}

private extension Array where Element: TextChangeable {
    /// Returns the array with a change made to the text of each element.
    /// - Parameter change: Change to make to each element.
    /// - Returns: The array of changed elements.
    /// - Throws: ``CopyError`` when the change can't be made to an element.
    func applyingText(_ change: TextChange) throws(CopyError) -> Self {
        try map { element throws(CopyError) in try element.applying(change) }
    }
}
