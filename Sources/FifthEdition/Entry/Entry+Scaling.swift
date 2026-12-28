//
//  Entry+Scaling.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Entry {
    /// Returns the entry with the amounts of the ingredients in it multiplied.
    ///
    /// Ingredients are found in lists and in blocks of entries, however deeply they are nested. Any other entry is
    /// returned as it is.
    ///
    /// - Parameter factor: Number to multiply the amounts by.
    func scaled(by factor: Double) -> Self {
        switch self {
        case let .ingredient(ingredient): .ingredient(ingredient.scaled(by: factor))
        case let .section(block): .section(block.scaled(by: factor))
        case let .entries(block): .entries(block.scaled(by: factor))
        case let .inset(block): .inset(block.scaled(by: factor))
        case let .list(list): .list(list.scaled(by: factor))
        default: self
        }
    }
}

private extension Entry.Entries {
    /// Returns the block with the amounts of the ingredients in it multiplied.
    /// - Parameter factor: Number to multiply the amounts by.
    func scaled(by factor: Double) -> Self {
        var block = self
        block.entries = entries.map { $0.scaled(by: factor) }
        return block
    }
}

private extension Entry.List {
    /// Returns the list with the amounts of the ingredients in it multiplied.
    /// - Parameter factor: Number to multiply the amounts by.
    func scaled(by factor: Double) -> Self {
        var list = self
        list.items = items.map { $0.scaled(by: factor) }
        return list
    }
}
