//
//  KeyedEncodingContainer+SpellSources.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedEncodingContainer {
    /// Encodes homebrew spells, each with what has it.
    /// - Parameters:
    ///   - spells: Spells to encode.
    ///   - sources: Classes and others that have each spell.
    ///   - key: Key of the array of spells.
    /// - Throws: `EncodingError` when `sources` has a spell that isn't in `spells`, which nothing would say.
    mutating func encodeSpells(_ spells: [Spell], sources: SpellSources, forKey key: Key) throws {
        let missing = Set(sources.spells.keys).subtracting(spells.map(\.uid))
        guard missing.isEmpty else {
            throw EncodingError.invalidValue(sources, .init(
                codingPath: codingPath + [key],
                debugDescription: "Spells are missing: \(missing.map(\.string).sorted().joined(separator: ", "))",
            ))
        }
        guard !spells.isEmpty else { return }

        try encode(spells.map { SpellElement(spell: $0, classes: sources.spells[$0.uid]) }, forKey: key)
    }
}

/// Homebrew spell together with what has it, which are coded as one object.
private struct SpellElement: Encodable {
    /// Spell itself.
    let spell: Spell

    /// Classes and others that have the spell, or `nil` when it doesn't say.
    let classes: SpellSources.Classes?

    func encode(to encoder: any Encoder) throws {
        try spell.encode(to: encoder)
        try classes?.encode(to: encoder, configuration: .spell)
    }
}
