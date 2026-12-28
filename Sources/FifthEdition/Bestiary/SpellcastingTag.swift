//
//  SpellcastingTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Tag for the kind of spellcasting a creature has, used for filtering.
public enum SpellcastingTag: String, CaseIterable, Codable, Sendable {
    /// Creature casts spells using psionics.
    case psionics

    /// Creature casts spells innately.
    case innate

    /// Creature casts spells only in one of its forms.
    case formOnly = "Form Only"

    /// Creature shares its spellcasting with other creatures.
    case shared

    /// Creature casts spells in a way not otherwise listed.
    case other

    /// Creature casts spells from the Artificer spell list.
    case artificer = "Class, Artificer"

    /// Creature casts spells from the Bard spell list.
    case bard = "Class, Bard"

    /// Creature casts spells from the Cleric spell list.
    case cleric = "Class, Cleric"

    /// Creature casts spells from the Druid spell list.
    case druid = "Class, Druid"

    /// Creature casts spells from the Paladin spell list.
    case paladin = "Class, Paladin"

    /// Creature casts spells from the Ranger spell list.
    case ranger = "Class, Ranger"

    /// Creature casts spells from the Sorcerer spell list.
    case sorcerer = "Class, Sorcerer"

    /// Creature casts spells from the Warlock spell list.
    case warlock = "Class, Warlock"

    /// Creature casts spells from the Wizard spell list.
    case wizard = "Class, Wizard"
}
