//
//  CharacterClass+CopyingTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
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
    func `Copy changes the list of features and adds columns`() throws {
        let json = #"""
        {
            "name": "Death Knight",
            "source": "HB",
            "_copy": {
                "name": "Paladin",
                "source": "XPHB",
                "_mod": {
                    "classFeatures": [
                        {"mode": "replaceTxt", "replace": "Paladin", "with": "Death Knight"},
                        {"mode": "appendArr", "items": "Death Coil|Death Knight|HB|2"}
                    ],
                    "classTableGroups": {
                        "mode": "appendArr",
                        "items": {"colLabels": ["Runes"], "rows": [[3]]}
                    }
                }
            }
        }
        """#
        let copy = try decodeCopy(json: json, of: Self.paladin)
        #expect(copy.features == ["Lay On Hands|Death Knight|XPHB|1", "Death Coil|Death Knight|HB|2"])
        #expect(copy.tableGroups == Self.paladin.tableGroups + [
            ClassTableGroup(columns: ["Runes"], rows: .entries([[.integer(3)]])),
        ])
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

struct CharacterClassVersionsTests {
    @Test
    func `Version follows its class and changes the labels of its columns`() throws {
        let json = #"""
        {
            "class": [{
                "name": "Paladin",
                "source": "XPHB",
                "page": 109,
                "otherSources": [{"source": "HB"}],
                "referenceSources": ["HB"],
                "hd": {"number": 1, "faces": 10},
                "casterProgression": "1/2",
                "spellcastingAbility": "cha",
                "classTableGroups": [
                    {"colLabels": ["{@filter 1|spells|level=1|class=Paladin}"], "rows": [[2]]}
                ],
                "hasFluff": true,
                "_versions": [{
                    "name": "Paladin; Death Knight",
                    "source": "HB",
                    "spellcastingAbility": "con",
                    "_mod": {
                        "classTableGroups": {
                            "mode": "replaceTxt",
                            "replace": "class=Paladin",
                            "with": "class=Death Knight",
                            "props": ["colLabels"],
                            "tagInsensitive": true
                        }
                    }
                }]
            }]
        }
        """#
        let classes = try JSONDecoder().decode(
            Classes.self,
            from: Data(json.utf8),
            configuration: Classes.emptyConfiguration(editions: [:]),
        ).classes
        #expect(classes.map(\.name) == ["Paladin", "Paladin; Death Knight"])
        #expect(classes[0].versions == [classes[1].uid])
        #expect(classes[1] == CharacterClass(
            name: "Paladin; Death Knight",
            source: "HB",
            page: 109,
            versionOf: "Paladin|XPHB",
            hitDie: .d10,
            spellcasting: .init(progression: .half, ability: .constitution),
            tableGroups: [
                ClassTableGroup(
                    columns: ["{@filter 1|spells|level=1|class=Death Knight}"],
                    rows: .entries([[.integer(2)]]),
                ),
            ],
            hasFluff: true,
        ))
    }

    @Test
    func `Class is encoded with its versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Paladin",
                "source": "XPHB",
                "_versionUIDs": [
                    {
                        "name": "Paladin; Death Knight",
                        "source": "HB"
                    }
                ]
            }
            """,
            value: CharacterClass(name: "Paladin", source: "XPHB", versions: ["Paladin; Death Knight|HB"]),
        )
    }

    @Test
    func `Version is encoded with its class`() throws {
        try testCodable(
            json: """
            {
                "name": "Paladin; Death Knight",
                "source": "HB",
                "_versionOf": {
                    "name": "Paladin",
                    "source": "XPHB"
                }
            }
            """,
            value: CharacterClass(name: "Paladin; Death Knight", source: "HB", versionOf: "Paladin|XPHB"),
        )
    }
}
