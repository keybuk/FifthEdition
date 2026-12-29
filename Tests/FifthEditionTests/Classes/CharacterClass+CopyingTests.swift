//
//  CharacterClass+CopyingTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassCopyingTests {
    static let paladin = CharacterClass(
        name: "Paladin",
        source: "XPHB",
        page: 109,
        edition: .modern,
        primaryAbility: [[.strength, .charisma]],
        hitDie: .d10,
        spellcasting: .init(progression: .half, ability: .charisma),
        features: ["Lay On Hands|Paladin|XPHB|1"],
        tableGroups: [
            ClassTableGroup(columns: ["{@filter 1|spells|level=1|class=Paladin}"], rows: .spellSlots([[2]])),
        ],
        weaponMasteries: [1: 2],
    )

    @Test
    func `Copy takes what it leaves out and changes the labels of its columns`() throws {
        let json = #"""
        {
            "name": "Death Knight",
            "source": "WoW",
            "reskinOf": ["Paladin|XPHB"],
            "classFeatures": ["Death Coil|Death Knight|WoW|1"],
            "_copy": {
                "name": "Paladin",
                "source": "XPHB",
                "_mod": {
                    "classTableGroups": {
                        "mode": "replaceTxt",
                        "replace": "\\bclass=Paladin\\b",
                        "with": "class=Death Knight",
                        "flags": "i",
                        "props": ["colLabels"],
                        "tagInsensitive": true
                    }
                }
            }
        }
        """#
        #expect(try decodeCopy(json: json, of: Self.paladin) == CharacterClass(
            name: "Death Knight",
            source: "WoW",
            edition: .modern,
            copyOf: "Paladin|XPHB",
            primaryAbility: [[.strength, .charisma]],
            hitDie: .d10,
            spellcasting: .init(progression: .half, ability: .charisma),
            reskinOf: ["Paladin|XPHB"],
            features: ["Death Coil|Death Knight|WoW|1"],
            tableGroups: [
                ClassTableGroup(columns: ["{@filter 1|spells|level=1|class=Death Knight}"], rows: .spellSlots([[2]])),
            ],
            weaponMasteries: [1: 2],
        ))
    }

    @Test
    func `Copy takes the part of the spellcasting that it leaves out`() throws {
        let json = #"""
        {
            "name": "Shaman",
            "source": "HB",
            "spellcastingAbility": "wis",
            "_copy": {"name": "Paladin", "source": "XPHB"}
        }
        """#
        let copy = try decodeCopy(json: json, of: Self.paladin)
        #expect(copy.spellcasting == .init(progression: .half, ability: .wisdom))
    }

    @Test
    func `Copy is encoded with its parent`() throws {
        try testCodable(
            json: """
            {
                "name": "Death Knight",
                "source": "WoW",
                "_copyOf": {
                    "name": "Paladin",
                    "source": "XPHB"
                }
            }
            """,
            value: CharacterClass(name: "Death Knight", source: "WoW", copyOf: "Paladin|XPHB"),
        )
    }
}
