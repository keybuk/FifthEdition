//
//  LanguageTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Tag for a language a creature knows, used for filtering.
public enum LanguageTag: String, CaseIterable, Codable, Sendable {
    /// Creature knows any languages of its creator's choice.
    case any = "Any (Choose)"

    /// Creature knows all languages.
    case all

    /// Creature understands the languages it knows, but can't speak them.
    case cantSpeakKnownLanguages = "Can't Speak Known Languages"

    /// Creature knows the languages it knew in life.
    case languagesKnownInLife = "Languages Known in Life"

    /// Creature has telepathy.
    case telepathy

    /// Creature knows a language not otherwise listed.
    case other

    /// Creature knows Abyssal.
    case abyssal

    /// Creature knows Aquan.
    case aquan

    /// Creature knows Auran.
    case auran

    /// Creature knows Celestial.
    case celestial

    /// Creature knows Common.
    case common

    /// Creature knows Common Sign Language.
    case commonSignLanguage = "Common Sign Language"

    /// Creature knows Deep Speech.
    case deepSpeech = "Deep Speech"

    /// Creature knows Draconic.
    case draconic

    /// Creature knows Druidic.
    case druidic

    /// Creature knows Dwarvish.
    case dwarvish

    /// Creature knows Elvish.
    case elvish

    /// Creature knows Giant.
    case giant

    /// Creature knows Gith.
    case gith

    /// Creature knows Gnomish.
    case gnomish

    /// Creature knows Goblin.
    case goblin

    /// Creature knows Halfling.
    case halfling

    /// Creature knows Ignan.
    case ignan

    /// Creature knows Infernal.
    case infernal

    /// Creature knows Orc.
    case orc

    /// Creature knows Primordial.
    case primordial

    /// Creature knows Sylvan.
    case sylvan

    /// Creature knows Terran.
    case terran

    /// Creature knows Thieves' Cant.
    case thievesCant = "Thieves' cant"

    /// Creature knows Undercommon.
    case undercommon
}
