//
//  SpellcastingChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Change that a copy makes to a spellcasting entry.
///
/// ```swift
/// var spellcasting = innateSpellcasting
/// try spellcasting.apply(.append([.will: [.always: ["{@spell darkness}"]]]))
/// ```
public enum SpellcastingChange: Equatable, Hashable, Sendable {
    /// Adds spells, merging slot spells into the level's spells in alphabetical order.
    case append(_ spells: [Spellcasting.List: [Spellcasting.Casting: [Spellcasting.Spell]]])

    /// Removes spells.
    case remove(_ spells: [Spellcasting.List: [Spellcasting.Casting: [Spellcasting.Spell]]])

    /// Replaces spells, failing when the entry doesn't have one.
    case replace(_ replacements: [Spellcasting.List: [Spellcasting.Casting: [SpellReplacement]]])

    /// Changes the text of the entry.
    case text(TextChange)
}
