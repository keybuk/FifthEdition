//
//  Creature+PreservableProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Creature: CopyableContent {
    /// Template that a copy of a creature may apply.
    public typealias Template = CreatureTemplate
}

public extension Creature {
    /// Property that a copy of a creature takes from its parent only when ``Copy/preserve`` holds it.
    ///
    /// These describe one printing of a creature, such as its page, token and art, which a copy printed somewhere
    /// else doesn't take by default. Cases are in the order of the properties of ``Creature``.
    enum PreservableProperty: String, CaseIterable, Equatable, Hashable, Sendable {
        // These are the keys 5etools requires to be preserved for every type, and those it adds for creatures.

        /// ``Creature/page``.
        case page

        /// ``Creature/srd``.
        case srd

        /// ``Creature/srd52``.
        case srd52

        /// ``Creature/basicRules``.
        case basicRules

        /// ``Creature/basicRules2024``.
        case basicRules2024

        /// ``Creature/otherSources``.
        case otherSources

        /// ``Creature/referenceSources``.
        case referenceSources

        /// ``Creature/reprintedAs``.
        case reprintedAs

        /// Versions of the creature.
        case versions = "_versions"

        /// ``Creature/legendaryGroup``.
        case legendaryGroup

        /// Variants of the creature.
        case variants = "variant"

        /// ``Creature/habitat``.
        case habitat = "environment"

        /// ``Creature/canBeFamiliar``.
        case canBeFamiliar = "familiar"

        /// ``Creature/dragonColor``.
        case dragonColor = "dragonCastingColor"

        /// ``Creature/hasToken``.
        case hasToken

        /// ``Creature/tokenCredit``.
        case tokenCredit

        /// ``Creature/isTokenCustom``.
        case isTokenCustom = "tokenCustom"

        /// ``Creature/foundryTokenScale``.
        case foundryTokenScale

        /// ``Creature/art``.
        case art = "altArt"

        /// ``Creature/soundClip``.
        case soundClip

        /// ``Creature/hasFluff``.
        case hasFluff

        /// ``Creature/hasFluffImages``.
        case hasFluffImages
    }
}
