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
                otherSources: [Source("MM", page: .number(38))],
                additionalSources: [Source("EFA", page: .number(69))],
                referenceSources: ["XMM"],
                size: [.huge],
                type: [.undead],
                alignment: [.chaoticEvil],
                armorClass: [.ac(20)],
                hitPoints: .hp(.dice(.d8, count: 10) + 10),
                speeds: Creature.Speeds(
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
                    Gear(name: "Dagger", source: "XPHB", quantity: 6),
                    Gear(name: "Studded Leather Armor", source: "XPHB"),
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
    func `Creature with complete stat block`() throws {
        try testCodable(
            json: """
            {
                "name": "Adult Red Dragon",
                "group": [
                    "Chromatic Dragons"
                ],
                "source": "XMM",
                "page": 255,
                "srd52": true,
                "basicRules2024": true,
                "referenceSources": [
                    "FRAiF"
                ],
                "size": [
                    "H"
                ],
                "type": {
                    "type": "dragon",
                    "tags": [
                        "chromatic"
                    ]
                },
                "alignment": [
                    "C",
                    "E"
                ],
                "ac": [
                    19
                ],
                "hp": {
                    "average": 256,
                    "formula": "19d12 + 133"
                },
                "speed": {
                    "walk": 40,
                    "climb": 40,
                    "fly": 80
                },
                "initiative": {
                    "proficiency": 2
                },
                "str": 27,
                "dex": 10,
                "con": 25,
                "int": 16,
                "wis": 13,
                "cha": 23,
                "save": {
                    "dex": "+6",
                    "wis": "+7"
                },
                "skill": {
                    "perception": "+13",
                    "stealth": "+6"
                },
                "senses": [
                    "blindsight 60 ft.",
                    "darkvision 120 ft."
                ],
                "passive": 23,
                "immune": [
                    "fire"
                ],
                "languages": [
                    "Common",
                    "Draconic"
                ],
                "cr": {
                    "cr": "17",
                    "xpLair": 20000
                },
                "spellcasting": [
                    {
                        "name": "Spellcasting",
                        "type": "spellcasting",
                        "headerEntries": [
                            "The dragon casts one of the following spells, requiring no Material components and using Charisma as the spellcasting ability (spell save {@dc 20}, {@hit 12} to hit with spell attacks):"
                        ],
                        "will": [
                            "{@spell Command|XPHB} (level 2 version)",
                            "{@spell Detect Magic|XPHB}",
                            "{@spell Scorching Ray|XPHB}"
                        ],
                        "daily": {
                            "1": [
                                "{@spell Fireball|XPHB}"
                            ]
                        },
                        "ability": "cha",
                        "displayAs": "action"
                    }
                ],
                "trait": [
                    {
                        "name": "Legendary Resistance (3/Day, or 4/Day in Lair)",
                        "entries": [
                            "If the dragon fails a saving throw, it can choose to succeed instead."
                        ]
                    }
                ],
                "action": [
                    {
                        "name": "Multiattack",
                        "entries": [
                            "The dragon makes three Rend attacks. It can replace one attack with a use of Spellcasting to cast {@spell Scorching Ray|XPHB}."
                        ]
                    },
                    {
                        "name": "Rend",
                        "entries": [
                            "{@atkr m} {@hit 14}, reach 10 ft. {@h}13 ({@damage 1d10 + 8}) Slashing damage plus 5 ({@damage 2d4}) Fire damage."
                        ]
                    },
                    {
                        "name": "Fire Breath {@recharge 5}",
                        "entries": [
                            "{@actSave dex} {@dc 21}, each creature in a 60-foot {@variantrule Cone [Area of Effect]|XPHB|Cone}. {@actSaveFail} 59 ({@damage 17d6}) Fire damage. {@actSaveSuccess} Half damage."
                        ]
                    }
                ],
                "legendaryActionsLair": 4,
                "legendary": [
                    {
                        "name": "Commanding Presence",
                        "entries": [
                            "The dragon uses Spellcasting to cast {@spell Command|XPHB} (level 2 version). The dragon can't take this action again until the start of its next turn."
                        ]
                    },
                    {
                        "name": "Fiery Rays",
                        "entries": [
                            "The dragon uses Spellcasting to cast {@spell Scorching Ray|XPHB}. The dragon can't take this action again until the start of its next turn."
                        ]
                    },
                    {
                        "name": "Pounce",
                        "entries": [
                            "The dragon moves up to half its {@variantrule Speed|XPHB}, and it makes one Rend attack."
                        ]
                    }
                ],
                "legendaryGroup": {
                    "name": "Red Dragon",
                    "source": "XMM"
                },
                "environment": [
                    "hill",
                    "mountain"
                ],
                "treasure": [
                    "any"
                ],
                "dragonAge": "adult",
                "soundClip": {
                    "type": "internal",
                    "path": "bestiary/red-dragon.opus"
                },
                "traitTags": [
                    "Legendary Resistances"
                ],
                "senseTags": [
                    "B",
                    "SD"
                ],
                "actionTags": [
                    "Breath Weapon",
                    "Multiattack"
                ],
                "languageTags": [
                    "C",
                    "DR"
                ],
                "damageTags": [
                    "F",
                    "S"
                ],
                "damageTagsSpell": [
                    "F"
                ],
                "spellcastingTags": [
                    "O"
                ],
                "miscTags": [
                    "MA",
                    "RCH"
                ],
                "conditionInflictLegendary": [
                    "poisoned"
                ],
                "conditionInflictSpell": [
                    "prone"
                ],
                "savingThrowForced": [
                    "dexterity"
                ],
                "savingThrowForcedLegendary": [
                    "constitution"
                ],
                "savingThrowForcedSpell": [
                    "dexterity",
                    "wisdom"
                ],
                "hasToken": true,
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Creature(
                name: "Adult Red Dragon",
                group: ["Chromatic Dragons"],
                source: "XMM",
                page: .number(255),
                srd52: .present,
                basicRules2024: .present,
                referenceSources: ["FRAiF"],
                size: [.huge],
                type: Creature.Types(.dragon, tags: ["chromatic"]),
                alignment: [.chaoticEvil],
                armorClass: [.ac(19)],
                hitPoints: .hp(.dice(.d12, count: 19) + 133),
                speeds: [
                    .walk: [40],
                    .climb: [40],
                    .fly: [80],
                ],
                abilities: [
                    .strength: 27,
                    .dexterity: 10,
                    .constitution: 25,
                    .intelligence: 16,
                    .wisdom: 13,
                    .charisma: 23,
                ],
                savingThrows: [.dexterity: 6, .wisdom: 7],
                skills: [.perception: 13, .stealth: 6],
                initiative: .proficiency(.expertise),
                damageImmunities: [.damage(.fire)],
                senses: [
                    .sense(.blindsight, range: 60),
                    .sense(.darkvision, range: 120),
                ],
                passivePerception: 23,
                languages: [.common, .draconic],
                challenge: Creature.Challenge(.cr(17), lair: .xp(20000)),
                spellcasting: [
                    Spellcasting(
                        "Spellcasting",
                        headerEntries: [
                            "The dragon casts one of the following spells, requiring no Material components and using Charisma as the spellcasting ability (spell save {@dc 20}, {@hit 12} to hit with spell attacks):",
                        ],
                        spells: [
                            .will: [
                                .always: [
                                    "{@spell Command|XPHB} (level 2 version)",
                                    "{@spell Detect Magic|XPHB}",
                                    "{@spell Scorching Ray|XPHB}",
                                ],
                            ],
                            .daily: [.uses(1): ["{@spell Fireball|XPHB}"]],
                        ],
                        ability: .charisma,
                        section: .action,
                    ),
                ],
                trait: [
                    Creature.Trait(
                        "Legendary Resistance (3/Day, or 4/Day in Lair)",
                        entries: ["If the dragon fails a saving throw, it can choose to succeed instead."],
                    ),
                ],
                action: [
                    Creature.Action(
                        "Multiattack",
                        entries: [
                            "The dragon makes three Rend attacks. It can replace one attack with a use of Spellcasting to cast {@spell Scorching Ray|XPHB}.",
                        ],
                    ),
                    Creature.Action(
                        "Rend",
                        entries: [
                            "{@atkr m} {@hit 14}, reach 10 ft. {@h}13 ({@damage 1d10 + 8}) Slashing damage plus 5 ({@damage 2d4}) Fire damage.",
                        ],
                    ),
                    Creature.Action(
                        "Fire Breath {@recharge 5}",
                        entries: [
                            "{@actSave dex} {@dc 21}, each creature in a 60-foot {@variantrule Cone [Area of Effect]|XPHB|Cone}. {@actSaveFail} 59 ({@damage 17d6}) Fire damage. {@actSaveSuccess} Half damage.",
                        ],
                    ),
                ],
                legendaryGroup: Creature.LegendaryGroup(name: "Red Dragon", source: "XMM"),
                legendaryActionsLair: 4,
                legendary: [
                    Creature.Action(
                        "Commanding Presence",
                        entries: [
                            "The dragon uses Spellcasting to cast {@spell Command|XPHB} (level 2 version). The dragon can't take this action again until the start of its next turn.",
                        ],
                    ),
                    Creature.Action(
                        "Fiery Rays",
                        entries: [
                            "The dragon uses Spellcasting to cast {@spell Scorching Ray|XPHB}. The dragon can't take this action again until the start of its next turn.",
                        ],
                    ),
                    Creature.Action(
                        "Pounce",
                        entries: [
                            "The dragon moves up to half its {@variantrule Speed|XPHB}, and it makes one Rend attack.",
                        ],
                    ),
                ],
                habitat: [.hill, .mountain],
                treasure: [.any],
                dragonAge: .adult,
                spellcastingTags: [.other],
                traitTags: [.legendaryResistances],
                actionTags: [.breathWeapon, .multiattack],
                senseTags: [.blindsight, .superiorDarkvision],
                languageTags: [.common, .draconic],
                miscTags: [.hasMeleeAttacks, .hasReachAttacks],
                damageDealt: [.fire, .slashing],
                damageDealtSpell: [.fire],
                conditionInflictLegendary: [.poisoned],
                conditionInflictSpell: [.prone],
                savingThrowForced: [.dexterity],
                savingThrowForcedLegendary: [.constitution],
                savingThrowForcedSpell: [.dexterity, .wisdom],
                hasToken: true,
                soundClip: .path("bestiary/red-dragon.opus"),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity)),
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
                hitPoints: .hp(.dice(.d6, count: 2) + 10),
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
                            size: Creature.Sizes([.small, .medium]),
                            type: Creature.Types(.monstrosity)),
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
                            size: Creature.Sizes(.small,
                                                 note: "or larger"),
                            type: Creature.Types(.monstrosity)),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types([.fiend, .monstrosity])),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity,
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.fiend,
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
                            size: Creature.Sizes(.large),
                            type: Creature.Types(.special,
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
                            type: Creature.Types(.humanoid, typeNote: "(or the type of its ancestor)")),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity)),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity)),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity),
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
                            size: Creature.Sizes(.small),
                            type: Creature.Types(.monstrosity),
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
}
