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
    /// Speaks all languages.
    public static var all: Self

    // Languages from official sources.

    /// Language of aarakocra.
    public static var aarakocra: Self

    /// Language of aartuks.
    public static var aartuk: Self

    /// Abyssal, the language of demons.
    public static var abyssal: Self

    /// Aquan, the language of water elementals.
    public static var aquan: Self

    /// Auran, the language of air elementals.
    public static var auran: Self

    /// Language of blink dogs.
    @Option("blink dog") public static var blinkDog: Self

    /// Language of bothii.
    public static var bothii: Self

    /// Language of bullywugs.
    public static var bullywug: Self

    /// Celestial, the language of celestials.
    public static var celestial: Self

    /// Common, the shared language of most peoples.
    public static var common: Self

    /// Common sign language shared by most peoples.
    @Option("common sign language") public static var commonSignLanguage: Self

    /// Language of deep crows.
    @Option("deep crow") public static var deepCrow: Self

    /// Deep Speech, the language of aberrations.
    @Option("deep speech") public static var deepSpeech: Self

    /// Language of demodands.
    public static var demodand: Self

    /// Language of dohwar.
    public static var dohwar: Self

    /// Draconic, the language of dragons.
    public static var draconic: Self

    /// Druidic, the secret language of druids.
    public static var druidic: Self

    /// Dwarvish, the language of dwarves.
    public static var dwarvish: Self

    /// Elvish, the language of elves.
    public static var elvish: Self

    /// Endspeech, the language of endermen.
    public static var endspeech: Self

    /// Language of formians.
    public static var formian: Self

    /// Giant, the language of giants.
    public static var giant: Self

    /// Language of giant eagles.
    @Option("giant eagle") public static var giantEagle: Self

    /// Language of giant elk.
    @Option("giant elk") public static var giantElk: Self

    /// Language of giant owls.
    @Option("giant owl") public static var giantOwl: Self

    /// Language of gibberlings.
    public static var gibberling: Self

    /// Gith, the language of githyanki and githzerai.
    public static var gith: Self

    /// Gnoll, the language of gnolls.
    public static var gnoll: Self

    /// Gnomish, the language of gnomes.
    public static var gnomish: Self

    /// Goblin, the language of goblinoids.
    public static var goblin: Self

    /// Language of grell.
    public static var grell: Self

    /// Language of grungs.
    public static var grung: Self

    /// Language of hadozee.
    public static var hadozee: Self

    /// Halfling, the language of halflings.
    public static var halfling: Self

    /// Language of homarids.
    public static var homarid: Self

    /// Language of hook horrors.
    @Option("hook horror") public static var hookHorror: Self

    /// Language of ice toads.
    @Option("ice toad") public static var iceToad: Self

    /// Ignan, the language of fire elementals.
    public static var ignan: Self

    /// Infernal, the language of devils.
    public static var infernal: Self

    /// Language of ixitxachitl.
    public static var ixitxachitl: Self

    /// Kenderspeak, the language of kender.
    public static var kenderspeak: Self

    /// Language of kraul.
    public static var kraul: Self

    /// Language of kruthiks.
    public static var kruthik: Self

    /// Leonin, the language of leonin.
    public static var leonin: Self

    /// Language of maelephants.
    public static var maelephant: Self

    /// Language of merfolk.
    public static var merfolk: Self

    /// Language of modrons.
    public static var modron: Self

    /// Netherese, the language of ancient Netheril.
    public static var netherese: Self

    /// Orc, the language of orcs.
    public static var orc: Self

    /// Language of otyughs.
    public static var otyugh: Self

    /// Primordial, the language of elementals.
    public static var primordial: Self

    /// Aquan dialect of Primordial.
    @Option("primordial (aquan)") public static var primordialAquan: Self

    /// Auran dialect of Primordial.
    @Option("primordial (auran)") public static var primordialAuran: Self

    /// Ignan dialect of Primordial.
    @Option("primordial (ignan)") public static var primordialIgnan: Self

    /// Terran dialect of Primordial.
    @Option("primordial (terran)") public static var primordialTerran: Self

    /// Quori, the language of the quori.
    public static var quori: Self

    /// Language of sahuagin.
    public static var sahuagin: Self

    /// Language of skitterwidgets.
    public static var skitterwidget: Self

    /// Language of slaadi.
    public static var slaad: Self

    /// Solamnic, the language of Solamnia.
    public static var solamnic: Self

    /// Language of sphinxes.
    public static var sphinx: Self

    /// Sylvan, the language of fey.
    public static var sylvan: Self

    /// Language of tasloi.
    public static var tasloi: Self

    /// Terran, the language of earth elementals.
    public static var terran: Self

    /// Thayan, the language of Thay.
    public static var thayan: Self

    /// Thieves' cant, the secret language of rogues.
    @Option("thieves' cant") public static var thievesCant: Self

    /// Language of thri-kreen.
    @Option("thri-kreen") public static var thriKreen: Self

    /// Tletlahtolli, the language spoken in the volcanic region of Tletepec.
    public static var tletlahtolli: Self

    /// Language of tlincallis.
    public static var tlincalli: Self

    /// Language of troglodytes.
    public static var troglodyte: Self

    /// Language of umber hulks.
    @Option("umber hulk") public static var umberHulk: Self

    /// Undercommon, the trade language of the Underdark.
    public static var undercommon: Self

    /// Language of vegepygmies.
    public static var vegepygmy: Self

    /// Language of winter wolves.
    @Option("winter wolf") public static var winterWolf: Self

    /// Language of worgs.
    public static var worg: Self

    /// Language of yetis.
    public static var yeti: Self

    /// Yikaria, the language of yakfolk.
    public static var yikaria: Self

    /// Ziklight, the non-spoken language of clockwork horrors.
    public static var ziklight: Self
}

/// Sense.
///
/// Some creatures have special senses that help them perceive things in certain situations
@RawRepresentableOptions
public struct Sense: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Perceives its surroundings without relying on sight.
    public static var blindsight: Self

    /// Sees in dim light and darkness.
    public static var darkvision: Self

    /// Darkvision with a greater range.
    @Option("superior darkvision") public static var superiorDarkvision: Self

    /// Senses vibrations through the ground.
    public static var tremorsense: Self

    /// Sees things as they truly are.
    public static var truesight: Self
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
    /// Telepathy with a range in feet; `note` is additional human-readable text.
    case telepathy(range: Int, note: String? = nil)

    /// Special rules, given as human-readable text.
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
