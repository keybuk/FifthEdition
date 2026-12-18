//
//  Creature+SavingThrowsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureSavingThrowsCodableTests {
    @Test
    func `SavingThrows encodes as object`() throws {
        try testCodable(
            json: """
            {
                "str": "+2",
                "dex": "+4"
            }
            """,
            value: Creature.SavingThrows([
                .strength: .modifier(2),
                .dexterity: .modifier(4),
            ]),
        )
    }

    @Test
    func `SavingThrows encodes special`() throws {
        try testCodable(
            json: """
            {
                "str": "+2",
                "dex": "+4",
                "special": "advantage against humanoids",
            }
            """,
            value: Creature.SavingThrows([
                .strength: .modifier(2),
                .dexterity: .modifier(4),
            ],
            special: "advantage against humanoids"),
        )
    }

    @Test
    func `SavingThrows encodes special entry`() throws {
        try testCodable(
            json: """
            {
                "str": "+2",
                "special": {
                    "type": "entries",
                    "entries": [
                        "advantage against humanoids"
                    ]
                }
            }
            """,
            value: Creature.SavingThrows([
                .strength: .modifier(2),
            ],
            special: .entries(.init(entries: ["advantage against humanoids"]))),
        )
    }
}

struct CreatureSavingThrowsFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `savingThrows() formats sorted list of capitalized short name and modifier`() throws {
        let savingThrows = Creature.SavingThrows([
            .charisma: AbilityModifier.modifier(3),
            .wisdom: AbilityModifier.modifier(2),
        ])

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "Wis +2, Cha +3")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)

        var range = try #require(attributed.range(of: "Wis"))
        #expect(attributed[range].ability == .wisdom)

        range = try #require(attributed.range(of: "+2"))
        #expect(attributed[range].abilityModifier == savingThrows[.wisdom])
        #expect(attributed[range].roll == .savingThrow(ability: .wisdom, modifier: .modifier(2), name: nil))

        range = try #require(attributed.range(of: "Cha"))
        #expect(attributed[range].ability == .charisma)

        range = try #require(attributed.range(of: "+3"))
        #expect(attributed[range].abilityModifier == savingThrows[.charisma])
    }

    @Test
    func `savingThrows() sets no roll for a special modifier`() throws {
        let savingThrows = Creature.SavingThrows([
            .wisdom: AbilityModifier.special("as its rider"),
        ])

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        let attributed = formatter.attributed.format(savingThrows)

        let range = try #require(attributed.range(of: "as its rider"))
        #expect(attributed[range].abilityModifier == savingThrows[.wisdom])
        #expect(attributed[range].roll == nil)
    }

    @Test
    func `savingThrows(case:) formats sorted list of lowercased short name and modifier`() throws {
        let savingThrows = Creature.SavingThrows([
            .charisma: AbilityModifier.modifier(3),
            .wisdom: AbilityModifier.modifier(2),
        ])

        let formatter = Creature.SavingThrows.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "wis +2, cha +3")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)

        var range = try #require(attributed.range(of: "wis"))
        #expect(attributed[range].ability == .wisdom)

        range = try #require(attributed.range(of: "+2"))
        #expect(attributed[range].abilityModifier == savingThrows[.wisdom])

        range = try #require(attributed.range(of: "cha"))
        #expect(attributed[range].ability == .charisma)

        range = try #require(attributed.range(of: "+3"))
        #expect(attributed[range].abilityModifier == savingThrows[.charisma])
    }

    @Test
    func `savingThrows(width:) formats sorted list of capitalized name and modifier`() throws {
        let savingThrows = Creature.SavingThrows([
            .charisma: AbilityModifier.modifier(3),
            .wisdom: AbilityModifier.modifier(2),
        ])

        let formatter = Creature.SavingThrows.FormatStyle(width: .standard).locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "Wisdom +2, Charisma +3")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)

        var range = try #require(attributed.range(of: "Wisdom"))
        #expect(attributed[range].ability == .wisdom)

        range = try #require(attributed.range(of: "+2"))
        #expect(attributed[range].abilityModifier == savingThrows[.wisdom])

        range = try #require(attributed.range(of: "Charisma"))
        #expect(attributed[range].ability == .charisma)

        range = try #require(attributed.range(of: "+3"))
        #expect(attributed[range].abilityModifier == savingThrows[.charisma])
    }

    @Test
    func `savingThrows(case:width:) formats sorted list of lowercased name name and modifier`() throws {
        let savingThrows = Creature.SavingThrows([
            .charisma: AbilityModifier.modifier(3),
            .wisdom: AbilityModifier.modifier(2),
        ])

        let formatter = Creature.SavingThrows.FormatStyle(case: .lowercased, width: .standard).locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "wisdom +2, charisma +3")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)

        var range = try #require(attributed.range(of: "wisdom"))
        #expect(attributed[range].ability == .wisdom)

        range = try #require(attributed.range(of: "+2"))
        #expect(attributed[range].abilityModifier == savingThrows[.wisdom])

        range = try #require(attributed.range(of: "charisma"))
        #expect(attributed[range].ability == .charisma)

        range = try #require(attributed.range(of: "+3"))
        #expect(attributed[range].abilityModifier == savingThrows[.charisma])
    }

    @Test
    func `savingThrows() formats special at end`() throws {
        let savingThrows = Creature.SavingThrows(
            [
                .charisma: AbilityModifier.modifier(3),
                .wisdom: AbilityModifier.modifier(2),
            ],
            special: "advantage against humanoids",
        )

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "Wis +2, Cha +3, advantage against humanoids")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)

        var range = try #require(attributed.range(of: "Wis"))
        #expect(attributed[range].ability == .wisdom)

        range = try #require(attributed.range(of: "+2"))
        #expect(attributed[range].abilityModifier == savingThrows[.wisdom])

        range = try #require(attributed.range(of: "Cha"))
        #expect(attributed[range].ability == .charisma)

        range = try #require(attributed.range(of: "+3"))
        #expect(attributed[range].abilityModifier == savingThrows[.charisma])
    }

    @Test
    func `savingThrows() formats special of inline entries at end`() {
        let savingThrows = Creature.SavingThrows(
            [.charisma: AbilityModifier.modifier(3)],
            special: .inline(.init(entries: ["advantage against ", "{@b humanoids}"])),
        )

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        #expect(formatter.format(savingThrows) == "Cha +3, advantage against humanoids")
    }

    @Test
    func `savingThrows() formats special only`() {
        let savingThrows = Creature.SavingThrows([:],
                                                 special: "advantage against humanoids")

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "advantage against humanoids")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)
    }

    @Test
    func `savingThrows() formats markup in special`() throws {
        let savingThrows = Creature.SavingThrows([:],
                                                 special: "advantage against {@spell charm person}")

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "advantage against charm person")

        let attributed = formatter.attributed.format(savingThrows)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.savingThrows == savingThrows)

        let range = try #require(attributed.range(of: "charm person"))
        #expect(attributed[range].reference == .content(.spell, name: "charm person", source: nil))
    }

    @Test
    func `savingThrows() omits special entry that is not text`() {
        let savingThrows = Creature.SavingThrows(
            [
                .strength: .modifier(2),
            ],
            special: .entries(.init(entries: ["advantage against humanoids"])),
        )

        let formatter = Creature.SavingThrows.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(savingThrows)
        #expect(formatted == "Str +2")
    }
}

struct CreatureSavingThrowsInitTests {
    @Test
    func `init(_:) sets savingThrows`() {
        let savingThrows = Creature.SavingThrows([
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
        #expect(savingThrows.savingThrows == [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
    }

    @Test
    func `init(_:special:) sets savingThrows and special`() {
        let savingThrows = Creature.SavingThrows([.strength: .modifier(2)],
                                                 special: "advantage against humanoids")
        #expect(savingThrows.savingThrows == [.strength: .modifier(2)])
        #expect(savingThrows.special == "advantage against humanoids")
    }

    @Test
    func `init(dictionaryLiteral:) sets savingThrows`() {
        let savingThrows: Creature.SavingThrows = [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ]
        #expect(savingThrows.savingThrows == [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
    }
}

struct CreatureSavingThrowsSubscriptTests {
    @Test
    func `subscript(_:)`() {
        let savingThrows: Creature.SavingThrows = [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ]
        #expect(savingThrows[.strength] == .modifier(2))
        #expect(savingThrows[.dexterity] == .modifier(4))
        #expect(savingThrows[.wisdom] == nil)
    }
}
