//
//  CreatureTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureCodableTests {
    @Test
    func `Creature with minimal fields`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity"
            }
            """,
            value: Creature(
                name: "Gremlin",
                source: "XMM",
                size: [.small],
                type: [.monstrosity],
            ),
        )
    }

    @Test
    func `Creature that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin Cook",
                "source": "HB",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "_copyOf": {
                    "name": "Gremlin",
                    "source": "XMM"
                }
            }
            """,
            value: Creature(
                name: "Gremlin Cook",
                source: "HB",
                copyOf: "Gremlin|XMM",
                size: [.small],
                type: [.monstrosity],
            ),
        )
    }

    @Test
    func `Creature with versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "_versionUIDs": [
                    {
                        "name": "Gremlin (Elder)",
                        "source": "XMM"
                    },
                    {
                        "name": "Gremlin (Shadow)",
                        "source": "XMM"
                    }
                ]
            }
            """,
            value: Creature(
                name: "Gremlin",
                source: "XMM",
                versions: ["Gremlin (Elder)|XMM", "Gremlin (Shadow)|XMM"],
                size: [.small],
                type: [.monstrosity],
            ),
        )
    }

    @Test
    func `Creature that is a version`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin (Elder)",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "_versionOf": {
                    "name": "Gremlin",
                    "source": "XMM"
                }
            }
            """,
            value: Creature(
                name: "Gremlin (Elder)",
                source: "XMM",
                versionOf: "Gremlin|XMM",
                size: [.small],
                type: [.monstrosity],
            ),
        )
    }

    @Test
    func `Creature with typical fields`() throws {
        try testCodable(
            json: """
            {
                "name": "Evil Monkey",
                "source": "XMM",
                "page": 42,
                "otherSources": [
                    {
                        "source": "MM",
                        "page": 38
                    }
                ],
                "additionalSources": [
                    {
                        "source": "EFA",
                        "page": 69
                    }
                ],
                "referenceSources": [ "XMM" ],
                "size": [
                    "H"
                ],
                "type": "undead",
                "alignment": [
                    "C",
                    "E"
                ],
                "ac": [
                    20
                ],
                "hp": {
                    "average": 55,
                    "formula": "10d8 + 10"
                },
                "speed": {
                    "walk": 60,
                    "fly": {
                        "number": 60,
                        "condition": "(while dancing)"
                    },
                    "canHover": true
                },
                "str": 15,
                "dex": 14,
                "con": 13,
                "int": 12,
                "wis": 10,
                "cha": 8,
                "save": {
                    "str": "+4",
                    "cha": "+5"
                },
                "skill": {
                    "arcana": "+3",
                    "nature": "+5",
                    "perception": "+7"
                },
                "gear": [
                    {
                      "item": "Dagger|XPHB",
                      "quantity": 6
                    },
                    "Studded Leather Armor|XPHB"
                ],
                "senses": [
                    "darkvision 60 ft."
                ],
                "passive": 16,
                "languages": [
                    "Common",
                    "Undercommon"
                ],
                "cr": "5",
                "resource": [
                    {
                        "name": "Sorcery Points",
                        "value": 5
                    }
                ],
                "initiative": {
                    "proficiency": 1
                },
                "immune": [
                    "cold",
                    "poison",
                    {
                        "immune": [
                            "bludgeoning",
                            "piercing",
                            "slashing"
                        ],
                        "note": "from nonmagical attacks",
                        "cond": true
                    }
                ],
                "conditionImmune": [
                    "charmed",
                    "frightened"
                ],
                "conditionInflict": [
                    "frightened"
                ],
                "savingThrowForced": [
                    "wisdom"
                ],
                "damageTags": [
                    "B"
                ],
                "damageTagsSpell": [
                    "Y"
                ],
                "environment": [
                    "underdark",
                    "planar, lower"
                ],
                "actionTags": [
                    "Frightful Presence"
                ],
                "languageTags": [
                    "C"
                ],
                "miscTags": [
                    "CUR",
                    "DIS"
                ],
                "senseTags": [
                    "D"
                ],
                "spellcastingTags": [
                    "I"
                ],
                "traitTags": [
                    "False Appearance",
                    "Unusual Nature"
                ],
                "treasure": [
                    "arcana"
                ],
                "familiar": true,
                "hasToken": true,
                "hasFluff": true,
                "hasFluffImages": true,
            }
            """,
            value: Creature(
                name: "Evil Monkey",
                source: "XMM",
                page: .number(42),
                otherSources: [Citation("MM", page: .number(38))],
                additionalSources: [Citation("EFA", page: .number(69))],
                referenceSources: ["XMM"],
                size: [.huge],
                type: [.undead],
                alignment: [.chaoticEvil],
                armorClass: [.ac(20)],
                hitPoints: .hp(10 * .d8 + 10),
                speeds: Speeds(
                    [
                        .walk: [60],
                        .fly: [.speed(60, condition: "(while dancing)")],
                    ],
                    canHover: true,
                ),
                abilities: [
                    .strength: 15,
                    .dexterity: 14,
                    .constitution: 13,
                    .intelligence: 12,
                    .wisdom: 10,
                    .charisma: 8,
                ],
                savingThrows: [.strength: 4, .charisma: 5],
                skills: [
                    .arcana: 3,
                    .nature: 5,
                    .perception: 7,
                ],
                initiative: .proficiency(.proficient),
                damageImmunities: [
                    .damage(.cold),
                    .damage(.poison),
                    .susceptible(
                        [
                            .damage(.bludgeoning),
                            .damage(.piercing),
                            .damage(.slashing),
                        ],
                        note: "from nonmagical attacks",
                        isConditional: true,
                    ),
                ],
                conditionImmunities: [
                    .condition(.charmed),
                    .condition(.frightened),
                ],
                gear: [
                    Gear("Dagger|XPHB", quantity: 6),
                    Gear("Studded Leather Armor|XPHB"),
                ],
                senses: [.sense(.darkvision, range: 60)],
                passivePerception: 16,
                languages: [.common, .undercommon],
                challenge: 5,
                resources: ["Sorcery Points": 5],
                habitat: [
                    .underdark,
                    .planarLower,
                ],
                treasure: [.arcana],
                canBeFamiliar: true,
                spellcastingTags: [
                    .innate,
                ],
                traitTags: [
                    .falseAppearance,
                    .unusualNature,
                ],
                actionTags: [
                    .frightfulPresence,
                ],
                senseTags: [
                    .darkvision,
                ],
                languageTags: [
                    .common,
                ],
                miscTags: [
                    .inflictsCurse,
                    .inflictsDisease,
                ],
                damageDealt: [
                    .bludgeoning,
                ],
                damageDealtSpell: [
                    .psychic,
                ],
                conditionInflict: [
                    .frightened,
                ],
                savingThrowForced: [
                    .wisdom,
                ],
                hasToken: true,
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Creature with sidekick properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": {
                    "type": "monstrosity",
                    "sidekickType": "spellcaster",
                    "sidekickTags": [
                        "attacker"
                    ],
                    "sidekickHidden": true
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            sidekick: Creature.Sidekick(type: .spellcaster,
                                                        tags: [Tag("attacker")],
                                                        isHidden: true),
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity)),
        )
    }

    @Test
    func `Creature with NPC properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Gizmo",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "isNamedCreature": true,
                "isNpc": true,
                "familiar": true
            }
            """,
            value: Creature(
                name: "Gizmo",
                isNamedCreature: true,
                isNPC: true,
                source: "XMM",
                size: [.small],
                type: [.monstrosity],
                canBeFamiliar: true,
            ),
        )
    }

    @Test
    func `Creature with summoned properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Talkie Toaster",
                "source": "RD",
                "size": [
                    "T"
                ],
                "type": "construct",
                "alignment": [
                    "C", "E",
                ],
                "ac": [
                    15
                ],
                "hp": {
                    "average": 17,
                    "formula": "2d6 + 10"
                },
                "speed": {
                    "walk": 0
                },
                "languages": [
                    "Common"
                ],
                "summonedBySpell": "Animate Toaster|RD",
                "summonedBySpellLevel": 6,
                "summonedByClass": "Artificer|EFA",
                "summonedScaleByPlayerLevel": true,
                "isNamedCreature": true,
                "isNpc": true
            }
            """,
            value: Creature(
                name: "Talkie Toaster",
                isNamedCreature: true,
                isNPC: true,
                source: "RD",
                size: [.tiny],
                type: [.construct],
                alignment: [.chaoticEvil],
                armorClass: [.ac(15)],
                hitPoints: .hp(2 * .d6 + 10),
                speeds: [.walk: [0]],
                languages: [.common],
                summonedBySpell: "Animate Toaster|RD",
                summonedBySpellLevel: 6,
                summonedByClass: "Artificer|EFA",
                summonedScaleByPlayerLevel: true,
            ),
        )
    }

    @Test
    func `Creature with multiple sizes`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S",
                    "M"
                ],
                "type": "monstrosity"
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes([.small, .medium]),
                            type: CreatureTypes(.monstrosity)),
        )
    }

    @Test
    func `Creature with null group`() throws {
        let json = """
        {
            "name": "Gremlin",
            "source": "XMM",
            "size": [
                "S"
            ],
            "type": "humanoid",
            "group": null
        }
        """
        let creature = try JSONDecoder().decode(Creature.self, from: #require(json.data(using: .utf8)))
        #expect(creature.group == [])
    }

    @Test
    func `Creature with size note`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "sizeNote": "or larger",
                "type": "monstrosity"
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small,
                                        note: "or larger"),
                            type: CreatureTypes(.monstrosity)),
        )
    }

    @Test
    func `Creature with choice of type in object`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": {
                    "type": {
                        "choose": [
                            "fiend",
                            "monstrosity"
                        ]
                    }
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small),
                            type: CreatureTypes([.fiend, .monstrosity])),
        )
    }

    @Test
    func `Creature with type tags in object`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": {
                    "type": "monstrosity",
                    "tags": [
                        "mogwai"
                    ]
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity,
                                                tags: [Tag("mogwai")])),
        )
    }

    @Test
    func `Creature with type note in object`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": {
                    "type": "fiend",
                    "note": "only when hungry"
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small),
                            type: CreatureTypes(.fiend,
                                                note: "only when hungry")),
        )
    }

    @Test
    func `Creature with hidden type in object`() throws {
        try testCodable(
            json: """
            {
                "name": "Bear Form",
                "source": "XPHB",
                "size": [
                    "L"
                ],
                "type": {
                    "type": "special",
                    "typeHidden": true
                },
                "typeNote": "(Your Creature Type Doesn't Change)"
            }
            """,
            value: Creature(name: "Bear Form",
                            source: "XPHB",
                            size: Sizes(.large),
                            type: CreatureTypes(.special,
                                                isHidden: true,
                                                typeNote: "(Your Creature Type Doesn't Change)")),
        )
    }

    @Test
    func `Creature with type note beside type`() throws {
        try testCodable(
            json: """
            {
                "name": "Dusk Elf",
                "source": "XPHB",
                "type": "humanoid",
                "typeNote": "(or the type of its ancestor)"
            }
            """,
            value: Creature(name: "Dusk Elf",
                            source: "XPHB",
                            type: CreatureTypes(.humanoid, typeNote: "(or the type of its ancestor)")),
        )
    }

    @Test
    func `Creature with sidekick level and type together`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "level": 2,
                "size": [
                    "S"
                ],
                "type": {
                    "type": "monstrosity",
                    "sidekickType": "expert",
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            sidekick: Creature.Sidekick(level: 2,
                                                        type: .expert),
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity)),
        )
    }

    @Test
    func `Creature with sidekick level without sidekick`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "level": 2,
                "size": [
                    "S"
                ],
                "type": "monstrosity",
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            sidekick: Creature.Sidekick(level: 2),
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity)),
        )
    }

    @Test
    func `Creature with alignment prefix`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "alignment": [
                    "C",
                    "E"
                ],
                "alignmentPrefix": "Typically ",
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity),
                            alignment: Creature.Alignments([.chaoticEvil], prefix: "Typically ")),
        )
    }

    @Test
    func `Creature with proficiency bonus`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "cr": "5",
                "pbNote": "+2",
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity),
                            challenge: Creature.Challenge(.cr(5),
                                                          proficiencyBonus: .bonus(2))),
        )
    }

    @Test
    func `Creature with proficiency bonus without challenge`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XMM",
                "size": [
                    "S"
                ],
                "type": "monstrosity",
                "pbNote": "+2",
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "XMM",
                            size: Sizes(.small),
                            type: CreatureTypes(.monstrosity),
                            challenge: Creature.Challenge(proficiencyBonus: .bonus(2))),
        )
    }

    @Test
    func `Creature without name throws`() {
        let json = """
        {
            "source": "XMM"
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.self, from: #require(json.data(using: .utf8)))
        }
    }

    @Test
    func `Creature without source throws`() {
        let json = """
        {
            "name": "Gremlin"
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.self, from: #require(json.data(using: .utf8)))
        }
    }

    @Test
    func `Creature with external sources`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "Homebrew",
                "externalSources": [
                    {
                        "entry": "Originally published on the author's blog."
                    },
                    {
                        "entry": {
                            "type": "entries",
                            "name": "Errata",
                            "entries": [
                                "See the errata document."
                            ]
                        }
                    }
                ]
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "Homebrew",
                            externalSources: [
                                "Originally published on the author's blog.",
                                .entries(.init(name: "Errata", entries: ["See the errata document."])),
                            ]),
        )
    }

    @Test
    func `Creature with token path`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "Homebrew",
                "tokenHref": {
                    "type": "internal",
                    "path": "bestiary/tokens/Homebrew/Gremlin.webp"
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "Homebrew",
                            tokenHref: .path("bestiary/tokens/Homebrew/Gremlin.webp")),
        )
    }

    @Test
    func `Creature with token URL`() throws {
        let url = try #require(URL(string: "https://example.com/gremlin.webp"))
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "Homebrew",
                "tokenHref": {
                    "type": "external",
                    "url": "https://example.com/gremlin.webp"
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "Homebrew",
                            tokenHref: .url(url)),
        )
    }

    @Test
    func `Creature with token URL by itself`() throws {
        let url = try #require(URL(string: "https://example.com/gremlin.webp"))
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "Homebrew",
                "tokenUrl": "https://example.com/gremlin.webp"
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "Homebrew",
                            tokenHref: .url(url)),
            encodedJson: """
            {
                "name": "Gremlin",
                "source": "Homebrew",
                "tokenHref": {
                    "type": "external",
                    "url": "https://example.com/gremlin.webp"
                }
            }
            """,
        )
    }

    @Test
    func `Creature with three-dimensional token`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "Homebrew",
                "tokenHref3d": {
                    "type": "external",
                    "url": "https://example.com/gremlin.glb"
                }
            }
            """,
            value: Creature(name: "Gremlin",
                            source: "Homebrew",
                            tokenHref3D: .url(#require(URL(string: "https://example.com/gremlin.glb")))),
        )
    }
}
