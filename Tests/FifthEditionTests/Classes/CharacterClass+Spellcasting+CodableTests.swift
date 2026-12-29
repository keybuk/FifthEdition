//
//  CharacterClass+Spellcasting+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassSpellcastingCodableTests {
    @Test
    func `Spellcasting with all properties`() throws {
        try testCodable(
            json: """
            {
                "casterProgression": "full",
                "spellcastingAbility": "int",
                "cantripProgression": [
                    3,
                    3
                ],
                "preparedSpells": "<$level$> + <$int_mod$>",
                "preparedSpellsProgression": [
                    4,
                    5
                ],
                "preparedSpellsChange": "restLong",
                "spellsKnownProgression": [
                    2,
                    3
                ],
                "spellsKnownProgressionFixed": [
                    6,
                    2
                ],
                "spellsKnownProgressionFixedAllowLowerLevel": true,
                "spellsKnownProgressionFixedByLevel": {
                    "11": {
                        "6": 1
                    },
                    "13": {
                        "7": 1
                    }
                }
            }
            """,
            value: CharacterClass.Spellcasting(
                progression: .full,
                ability: .intelligence,
                cantripsKnown: [3, 3],
                preparedSpellsFormula: "<$level$> + <$int_mod$>",
                preparedSpells: [4, 5],
                preparedSpellsChange: .longRest,
                spellsKnown: [2, 3],
                fixedSpellsKnown: [6, 2],
                canFixedSpellsBeLowerLevel: true,
                fixedSpellsKnownByLevel: [11: [6: 1], 13: [7: 1]],
            ),
        )
    }

    @Test
    func `Spellcasting of a class`() throws {
        try testCodable(
            json: """
            {
                "name": "Paladin",
                "source": "XPHB",
                "spellcastingAbility": "cha",
                "casterProgression": "1/2"
            }
            """,
            value: CharacterClass(
                name: "Paladin",
                source: "XPHB",
                spellcasting: .init(progression: .half, ability: .charisma),
            ),
        )
    }

    @Test
    func `Spellcasting of a subclass`() throws {
        try testCodable(
            json: """
            {
                "name": "Eldritch Knight",
                "shortName": "Eldritch Knight",
                "source": "XPHB",
                "className": "Fighter",
                "classSource": "XPHB",
                "casterProgression": "1/3",
                "spellcastingAbility": "int"
            }
            """,
            value: Subclass(
                name: "Eldritch Knight",
                shortName: "Eldritch Knight",
                source: "XPHB",
                characterClass: "Fighter|XPHB",
                spellcasting: .init(progression: .third, ability: .intelligence),
            ),
        )
    }

    @Test(arguments: [
        ("artificer", CharacterClass.Spellcasting.Progression.artificer),
        ("full", .full),
        ("1/2", .half),
        ("pact", .pact),
        ("1/3", .third),
    ])
    func `Progression`(name: String, progression: CharacterClass.Spellcasting.Progression) throws {
        try testCodable(json: "\"\(name)\"", value: progression)
    }

    @Test(arguments: [
        ("level", CharacterClass.Spellcasting.PreparedSpellsChange.level),
        ("restLong", .longRest),
        ("restShort", .shortRest),
    ])
    func `Change to prepared spells`(
        name: String,
        change: CharacterClass.Spellcasting.PreparedSpellsChange,
    ) throws {
        try testCodable(json: "\"\(name)\"", value: change)
    }
}
