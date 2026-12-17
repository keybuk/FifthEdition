//
//  Sense.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/20/26.
//

import RawRepresentableOptions

/// Languages.
///
/// Knowledge of a language means the creature can communicate in it, either or both by speaking it or read ing and
/// writing it.
@RawRepresentableOptions
public struct Language: CaseIterable, Codable, Equatable, Hashable, Sendable {
    private enum Options: String {
        /// Speaks all languages.
        case all

        // Languages from official sources.

        /// Language of aarakocra.
        case aarakocra

        /// Language of aartuks.
        case aartuk

        /// Abyssal, the language of demons.
        case abyssal

        /// Aquan, the language of water elementals.
        case aquan

        /// Auran, the language of air elementals.
        case auran

        /// Language of blink dogs.
        case blinkDog = "blink dog"

        /// Language of bothii.
        case bothii

        /// Language of bullywugs.
        case bullywug

        /// Celestial, the language of celestials.
        case celestial

        /// Common, the shared language of most peoples.
        case common

        /// Common sign language shared by most peoples.
        case commonSignLanguage = "common sign language"

        /// Language of deep crows.
        case deepCrow = "deep crow"

        /// Deep Speech, the language of aberrations.
        case deepSpeech = "deep speech"

        /// Language of demodands.
        case demodand

        /// Language of dohwar.
        case dohwar

        /// Draconic, the language of dragons.
        case draconic

        /// Druidic, the secret language of druids.
        case druidic

        /// Dwarvish, the language of dwarves.
        case dwarvish

        /// Elvish, the language of elves.
        case elvish

        /// Endspeech, the language of endermen.
        case endspeech

        /// Language of formians.
        case formian

        /// Giant, the language of giants.
        case giant

        /// Language of giant eagles.
        case giantEagle = "giant eagle"

        /// Language of giant elk.
        case giantElk = "giant elk"

        /// Language of giant owls.
        case giantOwl = "giant owl"

        /// Language of gibberlings.
        case gibberling

        /// Gith, the language of githyanki and githzerai.
        case gith

        /// Gnoll, the language of gnolls.
        case gnoll

        /// Gnomish, the language of gnomes.
        case gnomish

        /// Goblin, the language of goblinoids.
        case goblin

        /// Language of grell.
        case grell

        /// Language of grungs.
        case grung

        /// Language of hadozee.
        case hadozee

        /// Halfling, the language of halflings.
        case halfling

        /// Language of homarids.
        case homarid

        /// Language of hook horrors.
        case hookHorror = "hook horror"

        /// Language of ice toads.
        case iceToad = "ice toad"

        /// Ignan, the language of fire elementals.
        case ignan

        /// Infernal, the language of devils.
        case infernal

        /// Language of ixitxachitl.
        case ixitxachitl

        /// Kenderspeak, the language of kender.
        case kenderspeak

        /// Language of kraul.
        case kraul

        /// Language of kruthiks.
        case kruthik

        /// Leonin, the language of leonin.
        case leonin

        /// Language of maelephants.
        case maelephant

        /// Language of merfolk.
        case merfolk

        /// Language of modrons.
        case modron

        /// Netherese, the language of ancient Netheril.
        case netherese

        /// Orc, the language of orcs.
        case orc

        /// Language of otyughs.
        case otyugh

        /// Primordial, the language of elementals.
        case primordial

        /// Aquan dialect of Primordial.
        case primordialAquan = "primordial (aquan)"

        /// Auran dialect of Primordial.
        case primordialAuran = "primordial (auran)"

        /// Ignan dialect of Primordial.
        case primordialIgnan = "primordial (ignan)"

        /// Terran dialect of Primordial.
        case primordialTerran = "primordial (terran)"

        /// Quori, the language of the quori.
        case quori

        /// Language of sahuagin.
        case sahuagin

        /// Language of skitterwidgets.
        case skitterwidget

        /// Language of slaadi.
        case slaad

        /// Solamnic, the language of Solamnia.
        case solamnic

        /// Language of sphinxes.
        case sphinx

        /// Sylvan, the language of fey.
        case sylvan

        /// Language of tasloi.
        case tasloi

        /// Terran, the language of earth elementals.
        case terran

        /// Thayan, the language of Thay.
        case thayan

        /// Thieves' cant, the secret language of rogues.
        case thievesCant = "thieves' cant"

        /// Language of thri-kreen.
        case thriKreen = "thri-kreen"

        /// Tletlahtolli, the language spoken in the volcanic region of Tletepec.
        case tletlahtolli

        /// Language of tlincallis.
        case tlincalli

        /// Language of troglodytes.
        case troglodyte

        /// Language of umber hulks.
        case umberHulk = "umber hulk"

        /// Undercommon, the trade language of the Underdark.
        case undercommon

        /// Language of vegepygmies.
        case vegepygmy

        /// Language of winter wolves.
        case winterWolf = "winter wolf"

        /// Language of worgs.
        case worg

        /// Language of yetis.
        case yeti

        /// Yikaria, the language of yakfolk.
        case yikaria

        /// Ziklight, the non-spoken language of clockwork horrors.
        case ziklight
    }
}

/// Sense.
///
/// Some creatures have special senses that help them perceive things in certain situations
@RawRepresentableOptions
public struct Sense: CaseIterable, Codable, Equatable, Hashable, Sendable {
    private enum Options: String {
        /// Perceives its surroundings without relying on sight.
        case blindsight

        /// Sees in dim light and darkness.
        case darkvision

        /// Darkvision with a greater range.
        case superiorDarkvision = "superior darkvision"

        /// Senses vibrations through the ground.
        case tremorsense

        /// Sees things as they truly are.
        case truesight
    }
}

/// Telepathic range.
///
/// Telepathy is a magical ability that allows a creature to communicate mentally with another creature within a
/// specified range given in the associated value of ``telepathy(range:note:)``. Additional human-readable text may be
/// provided in `note`.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``Telepathy`` values to be
/// specified as integer and string literals.
///
/// The `note` associated value, and the text of ``special(_:)``, may contain inline markup, see <doc:Markup>.
public enum Telepathy: Equatable, Hashable, Sendable {
    case telepathy(range: Int, note: String? = nil)
    case special(String)
}

extension Telepathy: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``telepathy(range:note:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .telepathy(range: value)
    }

    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}
