//
//  Prerequisite+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PrerequisiteFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let modern: Prerequisite.FormatStyle = .prerequisite().locale(locale)

    static let legacy: Prerequisite.FormatStyle = .prerequisite(
        case: .lowercased,
        kind: .hidden,
        level: .ordinal,
        minimum: .spelledOut,
        training: .proficiency,
    ).locale(locale)

    static let expectedValues: [(Prerequisite, modern: String, legacy: String)] = [
        (Prerequisite(), "", ""),
        (Prerequisite(level: 4), "Level 4+", "4th level"),
        (Prerequisite(level: .init(9, class: .init("Warlock"))), "Level 9+", "9th level"),
        (
            Prerequisite(level: .init(2, class: .init("Warlock", visibility: [.content]))),
            "Level 2+ Warlock",
            "2nd level Warlock",
        ),
        (Prerequisite(level: .init(1, class: .init("Fighter", visibility: [.content, .list]))), "Fighter", "Fighter"),
        (Prerequisite(level: .init(1, class: .init("Fighter"))), "", ""),
        (
            Prerequisite(level: .init(
                7,
                class: .init("Fighter"),
                subclass: .init("Rune Knight", visibility: [.content]),
            )),
            "Level 7+ Fighter (Rune Knight)",
            "7th level Fighter (Rune Knight)",
        ),
        (Prerequisite(pact: .blade), "Pact of the Blade", "Pact of the Blade"),
        (Prerequisite(patron: .hexblade), "The Hexblade patron", "The Hexblade patron"),
        (Prerequisite(spells: [.cantrip("eldritch blast|PHB")]), "Eldritch Blast cantrip", "eldritch blast cantrip"),
        (
            Prerequisite(spells: [.curse("hex|PHB")]),
            "Hex spell or a warlock feature that curses",
            "hex spell or a warlock feature that curses",
        ),
        (
            Prerequisite(spells: [.matching(filter: "level=0", text: "a Warlock Cantrip That Deals Damage")]),
            "a Warlock Cantrip That Deals Damage",
            "a Warlock Cantrip That Deals Damage",
        ),
        (
            Prerequisite(spells: [.spell("hunger of hadar|XPHB"), .spell("hex|XPHB")]),
            "Hunger of Hadar or Hex",
            "hunger of hadar or hex",
        ),
        (
            Prerequisite(species: [.init("elf", subspecies: "drow"), .init("small race", text: "a Small race")]),
            "Elf (Drow) or a Small race Species",
            "elf (drow) or a Small race",
        ),
        (Prerequisite(alignments: [.lawfulGood]), "Lawful Good", "lawful good"),
        (Prerequisite(abilities: [[.strength: 13]]), "Strength 13+", "Strength 13 or higher"),
        (
            Prerequisite(abilities: [[.wisdom: 13], [.intelligence: 13]]),
            "Wisdom or Intelligence 13+",
            "Wisdom or Intelligence 13 or higher",
        ),
        (
            Prerequisite(abilities: [[.dexterity: 13, .wisdom: 13]]),
            "Dexterity and Wisdom 13+",
            "Dexterity and Wisdom 13 or higher",
        ),
        (
            Prerequisite(abilities: [[.dexterity: 13, .wisdom: 15]]),
            "Dexterity 13+ and Wisdom 15+",
            "Dexterity 13 or higher and Wisdom 15 or higher",
        ),
        (Prerequisite(proficiencies: [.armor(.medium)]), "Medium Armor Training", "Proficiency with medium armor"),
        (Prerequisite(proficiencies: [.armor(.shield)]), "Shield Training", "Proficiency with shields"),
        (Prerequisite(proficiencies: [.skills([])]), "Proficiency in a skill", "Proficiency in a skill"),
        (
            Prerequisite(proficiencies: [.skills([.medicine])]),
            "Proficiency in the Medicine skill",
            "Proficiency in the Medicine skill",
        ),
        (
            Prerequisite(proficiencies: [.skills([.religion, .medicine])]),
            "Proficiency in the Medicine and Religion skills",
            "Proficiency in the Medicine and Religion skills",
        ),
        (
            Prerequisite(proficiencies: [.skills([.religion]), .skills([.medicine])]),
            "Proficiency in the Religion or Medicine skill",
            "Proficiency in the Religion or Medicine skill",
        ),
        (Prerequisite(proficiencies: [.tools([])]), "Proficiency with a tool", "Proficiency with a tool"),
        (
            Prerequisite(proficiencies: [.tools([.herbalismKit]), .tools([.poisonersKit])]),
            "Proficiency with Herbalism Kit or Poisoner's Kit",
            "Proficiency with Herbalism Kit or Poisoner's Kit",
        ),
        (
            Prerequisite(proficiencies: [.weapon(.martial)]),
            "Proficiency with a martial weapon",
            "Proficiency with a martial weapon",
        ),
        (Prerequisite(proficiencies: [.weapons(.martial)]), "Martial Weapon Proficiency", "Martial Weapon Proficiency"),
        (Prerequisite(expertise: .skill), "Expertise in a skill", "Expertise in a skill"),
        (
            Prerequisite(spellcasting: .any),
            "The ability to cast at least one spell",
            "The ability to cast at least one spell",
        ),
        (Prerequisite(spellcasting: .feature), "Spellcasting Feature", "Spellcasting feature"),
        (
            Prerequisite(spellcasting: .featureOrPactMagic),
            "Spellcasting or Pact Magic Feature",
            "Spellcasting or Pact Magic feature",
        ),
        (
            Prerequisite(spellcasting: .preparation),
            "Spellcasting feature from a class that prepares spells",
            "Spellcasting feature from a class that prepares spells",
        ),
        (
            Prerequisite(spellcastingFocuses: [.any]),
            "Ability to use a Spellcasting Focus",
            "Ability to use a spellcasting focus",
        ),
        (
            Prerequisite(spellcastingFocuses: [.holySymbol, .arcane, .tool]),
            "Ability to use an Arcane Focus, a Holy Symbol, or a tool as a Spellcasting Focus",
            "Ability to use an Arcane Focus, a Holy Symbol, or a tool as a spellcasting focus",
        ),
        (
            Prerequisite(isPsionic: true),
            "Psionic Talent feature or Wild Talent feat",
            "Psionic Talent feature or Wild Talent feat",
        ),
        (Prerequisite(features: ["Fighting Style"]), "Fighting Style Feature", "Fighting Style"),
        (
            Prerequisite(features: ["Spellcasting", "Pact Magic"]),
            "Spellcasting or Pact Magic Features",
            "Spellcasting or Pact Magic",
        ),
        (
            Prerequisite(feats: [.init("initiate of high sorcery|DSotDQ")]),
            "Initiate of High Sorcery",
            "initiate of high sorcery",
        ),
        (
            Prerequisite(featCategories: [.init(.fightingStyle), .init(.origin, count: 2)]),
            "Any Fighting Style Feat or Any 2 Origin Feats",
            "Any Fighting Style Feat or Any 2 Origin Feats",
        ),
        (
            Prerequisite(optionalFeatures: [.init("pact of the legion|WoW")]),
            "Pact of the Legion",
            "pact of the legion",
        ),
        (
            Prerequisite(backgrounds: [.init("Rune Carver", text: "{@background Rune Carver|BGG}")]),
            "Rune Carver",
            "Rune Carver",
        ),
        (Prerequisite(items: ["A suit of armor"]), "A suit of armor", "A suit of armor"),
        (
            Prerequisite(itemTypes: [Sourced(.meleeWeapon)], itemProperties: [Sourced(.finesse), Sourced(.light)]),
            "Melee Weapon, Finesse and Light Property",
            "Melee Weapon, Finesse and Light Property",
        ),
        (Prerequisite(itemProperties: []), "No Other Properties", "No Other Properties"),
        (
            Prerequisite(campaigns: [.ravenloft, .eberron], cultures: ["Elven"], classGroups: [.mage]),
            "Eberron or Ravenloft Campaign, Elven Culture, Mage Group",
            "Eberron or Ravenloft Campaign, Elven Culture, Mage Group",
        ),
        (Prerequisite(memberships: [.harpers]), "Membership in the Harpers", "Membership in the Harpers"),
        (Prerequisite(other: "No other dragonmark"), "No other dragonmark", "No other dragonmark"),
        (
            Prerequisite(exclusiveFeatCategories: [.dragonmark]),
            "Can’t Have Another Dragonmark Feat",
            "Can’t Have Another Dragonmark Feat",
        ),
        (
            Prerequisite(level: 4, spellcasting: .featureOrPactMagic),
            "Level 4+, Spellcasting or Pact Magic Feature",
            "4th level, Spellcasting or Pact Magic feature",
        ),
        (
            Prerequisite(level: 4, proficiencies: [.armor(.heavy)], note: "Draw a {@b different} card."),
            "Level 4+, Heavy Armor Training. Draw a different card.",
            "4th level, Proficiency with heavy armor. Draw a different card.",
        ),
    ]

    @Test(arguments: expectedValues)
    func `prerequisite formats prerequisite`(prerequisite: Prerequisite, modern: String, legacy: String) {
        #expect(Self.modern.format(prerequisite) == modern)
        #expect(Self.legacy.format(prerequisite) == legacy)

        let attributed = Self.modern.attributed.format(prerequisite)
        #expect(String(attributed.characters) == modern)
        #expect(attributed.runs.allSatisfy { $0.prerequisite == prerequisite })
    }

    @Test
    func `Names of item properties refer to them`() throws {
        let attributed = Self.modern.attributed
            .format(Prerequisite(itemProperties: [Sourced(.finesse, source: "XPHB"), Sourced(.light)]))
        let range = try #require(attributed.range(of: "Finesse"))
        #expect(attributed[range].reference == .content(.itemProperty, name: "F", source: "XPHB"))
        #expect(attributed[range].itemProperty == .finesse)
    }

    @Test
    func `Names of content refer to it`() throws {
        let attributed = Self.modern.attributed.format(Prerequisite(level: 4, feats: [.init("spellfire spark|FRHoF")]))
        let range = try #require(attributed.range(of: "Spellfire Spark"))
        #expect(attributed[range].reference == .content(.feat, name: "spellfire spark", source: "FRHoF"))
    }
}

struct PrerequisiteListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [([Prerequisite], String)] = [
        ([], ""),
        ([Prerequisite(level: 4)], "Level 4+"),
        (
            [
                Prerequisite(level: 4, abilities: [[.strength: 13]]),
                Prerequisite(level: 4, abilities: [[.dexterity: 13]]),
            ],
            "Level 4+, Strength or Dexterity 13+",
        ),
        (
            [
                Prerequisite(
                    level: .init(1, class: .init("Fighter", visibility: [.content])),
                    campaigns: [.dragonlance],
                ),
                Prerequisite(
                    level: .init(1, class: .init("Paladin", visibility: [.content])),
                    campaigns: [.dragonlance],
                ),
                Prerequisite(backgrounds: [.init("Knight of Solamnia")], campaigns: [.dragonlance]),
            ],
            "Dragonlance Campaign; Fighter, Paladin, or Knight of Solamnia",
        ),
        (
            [
                Prerequisite(level: 4, feats: [.init("purple dragon rook|FRHoF")]),
                Prerequisite(proficiencies: [.weapons(.martial)]),
            ],
            "Level 4+, Purple Dragon Rook or Martial Weapon Proficiency",
        ),
        (
            [Prerequisite(level: 4), Prerequisite(level: 8, note: "It’s complicated.")],
            "Level 4+ Or, Level 8+. It’s complicated.",
        ),
    ]

    @Test(arguments: expectedValues)
    func `prerequisites formats prerequisites`(prerequisites: [Prerequisite], expected: String) {
        let formatted = prerequisites.formatted(.prerequisites().locale(Self.locale))
        #expect(formatted == expected)

        let attributed = prerequisites.formatted(.prerequisites().attributed.locale(Self.locale))
        #expect(String(attributed.characters) == expected)
    }
}
