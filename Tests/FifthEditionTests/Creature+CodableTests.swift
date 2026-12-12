//
//  Creature+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import Testing
@testable import FifthEdition

struct CreatureCodableTests {
    @Test
    func `Minimal creature`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "XDMG",
                "size": [
                    "S"
                ],
                "type": "monstrosity"
            }
            """,
            value: Creature(
                name: "Gremlin",
                source: "XDMG",
                size: [.small],
                type: [.monstrosity],
            ),
        )
    }

    @Test
    func `Typical creature`() throws {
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
                        "condition": "(hover)"
                    },
                    "canHover": true
                },
                "str": 16,
                "dex": 16,
                "con": 16,
                "int": 16,
                "wis": 16,
                "cha": 16,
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
                      "item": "dagger|xphb",
                      "quantity": 6
                    },
                    "studded leather armor|xphb"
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
                otherSources: [.init("MM", page: .number(38))],
                referenceSources: ["XMM"],
                size: [.huge],
                type: [.undead],
                alignment: [.chaoticEvil],
                armorClass: [.ac(20)],
                hitPoints: .hp(DiceNotation(.d8, count: 10, modifier: 10)),
                speeds: .init(
                    [
                        .walk: [60],
                        .fly: [.speed(60, condition: "(hover)")],
                    ],
                    canHover: true,
                ),
                abilities: [
                    .strength: 16,
                    .dexterity: 16,
                    .constitution: 16,
                    .intelligence: 16,
                    .wisdom: 16,
                    .charisma: 16,
                ],
                savingThrows: [.strength: 4, .charisma: 5],
                skills: [
                    .arcana: 3,
                    .nature: 5,
                    .perception: 7,
                ],
                initiative: .proficiency(.proficient),
                senses: [.sense(.darkvision, range: 60)],
                passivePerception: 16,
                languages: [.common, .undercommon],
                challenge: 5,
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
                conditionInflict: [
                    .frightened,
                ],
                savingThrowForced: [
                    .wisdom,
                ],
                damageDealt: [
                    .bludgeoning,
                ],
                damageDealtSpell: [
                    .psychic,
                ],
                environment: [
                    .underdark,
                    .planarLower,
                ],
                gear: [
                    .init("dagger|xphb", quantity: 6),
                    .init("studded leather armor|xphb"),
                ],
                treasure: [.arcana],
                actionTags: [
                    .frightfulPresence,
                ],
                languageTags: [
                    .common,
                ],
                miscTags: [
                    .inflictsCurse,
                    .inflictsDisease,
                ],
                senseTags: [
                    .darkvision,
                ],
                spellcastingTags: [
                    .innate,
                ],
                traitTags: [
                    .falseAppearance,
                    .unusualNature,
                ],
                canBeFamiliar: true,
                hasToken: true,
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func Sidekick() throws {
        try testCodable(
            // Test unusual combinations of properties.
            json: """
            {
                "name": "Fat Stig",
                "shortName": "Stig",
                "source": "TG",
                "level": 9,
                "size": [
                    "L"
                ],
                "sizeNote": "from eating",
                "type": {
                    "type": "humanoid",
                    "tags": [
                        "human"
                    ],
                    "sidekickType": "expert",
                    "sidekickTags": [
                        "driver"
                    ]
                },
                "alignment": [
                    "N"
                ],
                "alignmentPrefix": "usually",
                "ac": [
                    {
                        "ac": 16,
                        "from": [
                            "racing suit"
                        ]
                    }
                ],
                "hp": {
                    "special": "some say he is immortal"
                },
                "speed": "Varies",
                "initiative": {
                    "advantageMode": "adv"
                },
                "tool": {
                    "vehicles": "proficient",
                    "vehicles (land)": "expertise"
                },
                "passive": "10 + (PB × 2)",
                "pbNote": "+10",
                "vulnerable": [
                    "poison",
                ],
                "resist": [
                    {
                        "resist": [
                            "acid",
                            "cold",
                            "fire"
                        ],
                        "preNote": "While wearing racing suit:"
                    }
                ],
                "attachedItems": [
                    "racing suit|TG"
                ],
                "isNamedCreature": true,
                "isNpc": true,
                "hasToken": true,
                "tokenCustom": true,
                "tokenCredit": "BBC",
                "token": {
                    "name": "The Stig",
                    "source": "TG"
                }
            }
            """,
            value: Creature(
                name: "Fat Stig",
                shortName: .name("Stig"),
                source: "TG",
                sidekick: .init(level: 9, type: .expert, tags: ["driver"]),
                size: .init(.large, note: "from eating"),
                type: .init(.humanoid, tags: ["human"]),
                alignment: .init(.neutral, prefix: "usually"),
                armorClass: [.ac(16, from: ["racing suit"])],
                hitPoints: .special("some say he is immortal"),
                speeds: .varies,
                tool: .init([
                    .vehicles: "proficient",
                    .vehiclesLand: "expertise",
                ]),
                initiative: .advantage(.advantage),
                passivePerception: "10 + (PB × 2)",
                challenge: .init(proficiencyBonus: 10),
                damageVulnerabilities: [
                    .damage(.poison),
                ],
                damageResistances: [
                    .susceptible(
                        [
                            .damage(.acid),
                            .damage(.cold),
                            .damage(.fire),
                        ],
                        preNote: "While wearing racing suit:",
                    ),
                ],
                attachedItems: [
                    "racing suit|TG",
                ],
                isNamedCreature: true,
                isNPC: true,
                hasToken: true,
                token: .init(name: "The Stig", source: "TG"),
                tokenCredit: "BBC",
                isTokenCustom: true,
            ),
        )
    }

    @Test
    func `Summoned creature`() throws {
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
                "speed": 0,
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
                source: "RD",
                size: [.tiny],
                type: [.construct],
                alignment: [.chaoticEvil],
                armorClass: [.ac(15)],
                hitPoints: .hp(DiceNotation(.d6, count: 2, modifier: 10)),
                speeds: [.walk: [0]],
                languages: [.common],
                summonedBySpell: "Animate Toaster|RD",
                summonedBySpellLevel: 6,
                summonedByClass: "Artificer|EFA",
                summonedScaleByPlayerLevel: true,
                isNamedCreature: true,
                isNPC: true,
            ),
        )
    }

    @Test
    func `Creature encodes multiple sizes in array`() throws {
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
                            size: Creature.Sizes([.small, .medium]),
                            type: Creature.Types(.monstrosity)),
        )
    }

    @Test
    func `Creature encodes size note`() throws {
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
                            size: Creature.Sizes(.small,
                                                 note: "or larger"),
                            type: Creature.Types(.monstrosity)),
        )
    }

    @Test
    func `Creature encodes choice of type in object`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types([.fiend, .monstrosity])),
        )
    }

    @Test
    func `Creature encodes type tags in object`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity,
                                                 tags: [Tag("mogwai")])),
        )
    }

    @Test
    func `Creature encodes type note in object`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.fiend,
                                                 note: "only when hungry")),
        )
    }

    @Test
    func `Creature encodes hidden type in object`() throws {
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
                            size: Creature.Sizes(.large),
                            type: Creature.Types(.special, isHidden: true),
                            typeNote: "(Your Creature Type Doesn't Change)"),
        )
    }

    @Test
    func `Creature encodes sidekick level and type together`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity)),
        )
    }

    @Test
    func `Creature encodes sidekick level without sidekick`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity)),
        )
    }

    @Test
    func `Creature encodes sidekick in type`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity)),
        )
    }

    @Test
    func `Creature encodes alignment prefix in alignment`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity),
                            alignment: Creature.Alignments([.chaoticEvil], prefix: "Typically ")),
        )
    }

    @Test
    func `Creature encodes proficiency bonus in challenge`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity),
                            challenge: Creature.Challenge(.cr(5),
                                                          proficiencyBonus: .bonus(2))),
        )
    }

    @Test
    func `Creature encodes proficiency bonus without challenge`() throws {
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity),
                            challenge: Creature.Challenge(proficiencyBonus: .bonus(2))),
        )
    }
}

struct CreatureGearCodableTests {
    @Test
    func Gear() throws {
        try testCodable(
            json: """
            "chain mail|xphb"
            """,
            value: Creature.Gear("chain mail|xphb"),
        )
    }

    @Test
    func `Gear with quantity`() throws {
        try testCodable(
            json: """
            {
                "item": "dagger|xphb",
                "quantity": 4
            }
            """,
            value: Creature.Gear("dagger|xphb", quantity: 4),
        )
    }

    @Test
    func `Gear with displayName`() throws {
        try testCodable(
            json: """
            {
                "item": "dagger|xphb",
                "displayName": "Unsilvered Dagger"
            }
            """,
            value: Creature.Gear("dagger|xphb", displayName: "Unsilvered Dagger"),
        )
    }
}

struct CreatureShortNameCodableTests {
    @Test
    func Name() throws {
        try testCodable(
            json: """
            "name"
            """,
            value: Creature.ShortName.name("name"),
        )
    }

    @Test
    func `Use (full) name`() throws {
        try testCodable(
            json: """
            true
            """,
            value: Creature.ShortName.useName,
        )
    }
}

struct CreatureToolSetTests {
    @Test
    func `Tool set`() throws {
        try testCodable(
            json: """
            {
                "cobbler's tools": "+1",
                "smith's tools": "+2"
            }
            """,
            value: Creature.ToolSet([
                .cobblersTools: "+1",
                .smithsTools: "+2",
            ]),
        )
    }
}
