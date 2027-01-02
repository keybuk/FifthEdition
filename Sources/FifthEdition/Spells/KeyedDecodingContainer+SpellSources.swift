//
//  KeyedDecodingContainer+SpellSources.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedDecodingContainer {
    /// Decodes what has each of an array of homebrew spells, which the spells say themselves.
    /// - Parameter key: Key of the array of spells.
    /// - Returns: The classes and others that have each spell, without the spells that don't say.
    /// - Throws: `DecodingError` when the data is not valid.
    func decodeSpellSources(forKey key: Key) throws -> SpellSources {
        guard contains(key) else { return SpellSources() }

        var container = try nestedUnkeyedContainer(forKey: key)
        var sources = SpellSources()
        while !container.isAtEnd {
            let decoder = try container.superDecoder()
            let classes = try SpellSources.Classes(from: decoder, configuration: .spell)
            if classes != SpellSources.Classes() {
                // A few files have the same spell twice, each with classes of its own.
                try sources.spells[UID(from: decoder), default: SpellSources.Classes()].formUnion(classes)
            }
        }
        return sources
    }
}
