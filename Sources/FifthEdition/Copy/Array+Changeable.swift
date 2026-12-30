//
//  Array+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Array: Changeable where Element: Changeable & Named & Hashable, Element.Change: Hashable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed array.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: ListChange<Element>) throws(CopyError) -> Self {
        var array = self
        try array.apply(change)
        return array
    }

    /// Makes a change to the value.
    ///
    /// ```swift
    /// var traits = [Creature.Trait(name: "Keen Smell", ...), Creature.Trait(name: "Pack Tactics", ...)]
    /// try traits.apply(.removeNamed(["Keen Smell"]))
    /// // [Creature.Trait(name: "Pack Tactics", ...)]
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Throws: ``CopyError`` when the change can't be made, leaving the array as it was.
    public mutating func apply(_ change: ListChange<Element>) throws(CopyError) {
        // Work on a copy, so that a failure part of the way through leaves the array as it was.
        var array = self
        switch change {
        case let .append(items, ifMissing):
            array.append(contentsOf: ifMissing ? items.filter { !contains($0) } : items)
        case let .change(target, change):
            guard let index = array.firstIndex(matching: target) else { throw target.missingError }
            try array[index].apply(change)
        case let .each(change):
            array = try applying(each: change)
        case let .insert(items, index):
            array.insert(contentsOf: items, at: indices.contains(index) ? index : endIndex)
        case let .remove(items, force):
            for item in items {
                if let index = array.firstIndex(of: item) {
                    array.remove(at: index)
                } else if !force {
                    throw .missingItem
                }
            }
        case let .removeNamed(names, force):
            for name in names {
                if let index = array.firstIndex(where: { $0.name == name }) {
                    array.remove(at: index)
                } else if !force {
                    throw .missingName(name)
                }
            }
        case .removeAll:
            array.removeAll()
        case let .rename(names):
            for (name, newName) in names {
                guard let index = array.firstIndex(where: { $0.name == name }) else { throw .missingName(name) }
                array[index].name = newName
            }
        case let .replace(target, items, orAppend):
            if let index = array.firstIndex(matching: target) {
                array.replaceSubrange(index...index, with: items)
            } else if orAppend {
                array.append(contentsOf: items)
            } else {
                throw target.missingError
            }
        case let .replaceAll(items):
            array = items
        }
        self = array
    }
}

extension Array where Element: Changeable {
    /// Returns the array with the same change made to each element.
    /// - Parameter change: Change to make to each element.
    /// - Returns: The array of changed elements.
    /// - Throws: ``CopyError`` when the change can't be made to an element.
    func applying(each change: Element.Change) throws(CopyError) -> Self {
        try map { element throws(CopyError) in try element.applying(change) }
    }
}

private extension Array where Element: Changeable & Named & Hashable, Element.Change: Hashable {
    /// Returns the index of the first element that a target finds.
    /// - Parameter target: Way to find the element.
    /// - Returns: Index of the element, or `nil` when the target finds nothing.
    func firstIndex(matching target: ListChange<Element>.Target) -> Int? {
        switch target {
        case let .index(index): indices.contains(index) ? index : nil
        case let .matching(pattern): firstIndex { $0.name.contains(pattern.regex) }
        case let .named(name): firstIndex { $0.name == name }
        }
    }
}

private extension ListChange.Target {
    /// Error thrown when the target finds nothing.
    var missingError: CopyError {
        switch self {
        case let .index(index): .missingIndex(index)
        case let .matching(pattern): .missingName(pattern.source)
        case let .named(name): .missingName(name)
        }
    }
}
