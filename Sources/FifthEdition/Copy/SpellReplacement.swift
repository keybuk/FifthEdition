//
//  SpellReplacement.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

/// Spell that a copy replaces in a spellcasting entry, and the spells it puts in its place.
@MemberwiseInit(.public)
public struct SpellReplacement: Equatable, Hashable, Sendable {
    /// Spell to replace.
    @Init(label: "_")
    public var spell: Spellcasting.Spell

    /// Spells to put in its place.
    @Init(label: "with")
    public var replacements: [Spellcasting.Spell]
}
