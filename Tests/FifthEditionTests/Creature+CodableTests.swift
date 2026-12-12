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
                speed: .init(
                    [
                        .walk: .speed(60),
                        .fly: .conditional(60, condition: "(hover)"),
                    ],
                    canHover: true,
                ),
                initiative: .init(proficiency: .proficient),
                str: .score(16),
                dex: .score(16),
                con: .score(16),
                int: .score(16),
                wis: .score(16),
                cha: .score(16),
                save: .init(str: "+4", cha: "+5"),
                skill: .init([
                    .arcana: "+3",
                    .nature: "+5",
                    .perception: "+7",
                ]),
                senses: ["darkvision 60 ft."],
                passive: .score(16),
                languages: ["Common", "Undercommon"],
                challengeRating: .init("5"),
                damageImmunity: [
                    .damage(.cold),
                    .damage(.poison),
                    .conditional(
                        [
                            .damage(.bludgeoning),
                            .damage(.piercing),
                            .damage(.slashing),
                        ],
                        note: "from nonmagical attacks",
                        conditional: true,
                    ),
                ],
                conditionImmunity: [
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
                armorClass: [.obtained(16, from: ["racing suit"])],
                hitPoints: .special("some say he is immortal"),
                speed: .varies,
                initiative: .init(advantage: .advantage),
                tool: .init([
                    .vehicles: "proficient",
                    .vehiclesLand: "expertise",
                ]),
                passive: .special("10 + (PB × 2)"),
                proficiencyBonus: "+10",
                damageVulnerability: [
                    .damage(.poison),
                ],
                damageResistance: [
                    .conditional(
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
                speed: .init([.walk: .speed(0)]),
                languages: ["Common"],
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
}

struct CreatureAbilityScoreCodableTests {
    @Test
    func `Ability score`() throws {
        try testCodable(
            json: """
            16
            """,
            value: Creature.AbilityScore.score(16),
        )
    }

    @Test
    func `Special ability score`() throws {
        // This doesn't appear anywhere in the bestiary, but is valid in the schema.
        try testCodable(
            json: """
            {
                "special": "same as player"
            }
            """,
            value: Creature.AbilityScore.special("same as player"),
        )
    }
}

struct CreatureArmorClassCodableTests {
    @Test
    func `Armor class`() throws {
        try testCodable(
            json: """
            [
                15
            ]
            """,
            value: [
                Creature.ArmorClass.ac(15),
            ],
        )
    }

    @Test
    func `Obtained armor class`() throws {
        try testCodable(
            json: """
            [
                {
                    "ac": 16,
                    "from": [
                        "natural armor"
                    ]
                }
            ]
            """,
            value: [
                Creature.ArmorClass.obtained(
                    16,
                    from: ["natural armor"],
                ),
            ],
        )
    }

    @Test
    func `Conditional armor class`() throws {
        try testCodable(
            json: """
            [
                13,
                {
                    "ac": 17,
                    "condition": "with {@spell mage armor}",
                    "braces": true
                }
            ]
            """,
            value: [
                Creature.ArmorClass.ac(13),
                Creature.ArmorClass.obtained(
                    17,
                    condition: "with {@spell mage armor}",
                    braces: true,
                ),
            ],
        )
    }

    @Test
    func `Special armor class`() throws {
        try testCodable(
            json: """
            [
                {
                    "special": "12 + your Intelligence modifier"
                }
            ]
            """,
            value: [
                Creature.ArmorClass.special("12 + your Intelligence modifier"),
            ],
        )
    }
}

struct CreatureChallengeRatingCodableTests {
    @Test
    func `Challenge rating`() throws {
        try testCodable(
            json: """
            "17"
            """,
            value: Creature.ChallengeRating("17"),
        )
    }

    @Test
    func `Challenge rating with XP`() throws {
        try testCodable(
            json: """
            {
                "cr": "1",
                "xp": 100
            }
            """,
            value: Creature.ChallengeRating(
                "1",
                xp: 100,
            ),
        )
    }

    @Test
    func `Challenge rating with lair`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "lair": "6"
            }
            """,
            value: Creature.ChallengeRating(
                "5",
                lair: "6",
            ),
        )
    }

    @Test
    func `Challenge rating with lair XP`() throws {
        try testCodable(
            json: """
            {
                "cr": "14",
                "xpLair": 13000
            }
            """,
            value: Creature.ChallengeRating(
                "14",
                xpLair: 13000,
            ),
        )
    }

    @Test
    func `Challenge rating with mythic XP`() throws {
        try testCodable(
            json: """
            {
                "cr": "13",
                "xpMythic": 30000
            }
            """,
            value: Creature.ChallengeRating(
                "13",
                xpMythic: 30000,
            ),
        )
    }

    @Test
    func `Challenge rating with coven`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "coven": "6"
            }
            """,
            value: Creature.ChallengeRating(
                "5",
                coven: "6",
            ),
        )
    }
}

struct CreatureConditionImmunityCodableTests {
    @Test
    func `Condition immunity`() throws {
        try testCodable(
            json: """
            "blinded"
            """,
            value: Creature.ConditionImmunity.condition(.blinded),
        )
    }

    @Test
    func `Special condition immunity`() throws {
        try testCodable(
            json: """
            {
                "special": "immune to hungry"
            }
            """,
            value: Creature.ConditionImmunity.special("immune to hungry"),
        )
    }

    @Test
    func `Conditional immunity`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "charmed",
                    "frightened"
                ],
                "note": "while raging",
                "cond": true
            }
            """,
            value: Creature.ConditionImmunity.conditional(
                [
                    .condition(.charmed),
                    .condition(.frightened),
                ],
                note: "while raging",
                conditional: true,
            ),
        )
    }

    @Test
    func `Conditional immunity with pre-note`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "blinded",
                    "deafened"
                ],
                "preNote": "While hooded:"
            }
            """,
            value: Creature.ConditionImmunity.conditional(
                [
                    .condition(.blinded),
                    .condition(.deafened),
                ],
                preNote: "While hooded:",
            ),
        )
    }

    @Test
    func `Recursive conditional immunity`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "blinded",
                    "deafened",
                    {
                        "conditionImmune": [
                            "charmed",
                            "frightened"
                        ],
                        "note": "when sight or hearing required",
                        "cond": true
                    }
                ],
                "preNote": "While hooded:"
            }
            """,
            value: Creature.ConditionImmunity.conditional(
                [
                    .condition(.blinded),
                    .condition(.deafened),
                    .conditional(
                        [
                            .condition(.charmed),
                            .condition(.frightened),
                        ],
                        note: "when sight or hearing required",
                        conditional: true,
                    ),
                ],
                preNote: "While hooded:",
            ),
        )
    }
}

struct CreatureDamageImmunityCodableTests {
    @Test
    func `Damage immunity`() throws {
        try testCodable(
            json: """
            "necrotic"
            """,
            value: Creature.DamageImmunity.damage(.necrotic),
        )
    }

    @Test
    func `Special damage immunity`() throws {
        try testCodable(
            json: """
            {
                "special": "immune to custard damage"
            }
            """,
            value: Creature.DamageImmunity.special("immune to custard damage"),
        )
    }

    @Test
    func `conditional immunity`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "bludgeoning",
                    "piercing",
                    "slashing"
                ],
                "note": "from nonmagical attacks that aren't silvered",
                "cond": true
            }
            """,
            value: Creature.DamageImmunity.conditional(
                [
                    .damage(.bludgeoning),
                    .damage(.piercing),
                    .damage(.slashing),
                ],
                note: "from nonmagical attacks that aren't silvered",
                conditional: true,
            ),
        )
    }

    @Test
    func `conditional immunity pre note`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "psychic",
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Creature.DamageImmunity.conditional(
                [
                    .damage(.psychic),
                ],
                preNote: "While wearing tin foil hat:",
            ),
        )
    }

    @Test
    func `recursive conditional immunity`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "psychic",
                    {
                        "immune": [
                            "lightning"
                        ],
                        "note": "when grounded",
                        "cond": true
                    }
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Creature.DamageImmunity.conditional(
                [
                    .damage(.psychic),
                    .conditional(
                        [
                            .damage(.lightning),
                        ],
                        note: "when grounded",
                        conditional: true,
                    ),
                ],
                preNote: "While wearing tin foil hat:",
            ),
        )
    }
}

struct CreatureDamageResistanceCodableTests {
    @Test
    func `Damage resistance`() throws {
        try testCodable(
            json: """
            "necrotic"
            """,
            value: Creature.DamageResistance.damage(.necrotic),
        )
    }

    @Test
    func `Special damage resistance`() throws {
        try testCodable(
            json: """
            {
                "special": "resistant to custard damage"
            }
            """,
            value: Creature.DamageResistance.special("resistant to custard damage"),
        )
    }

    @Test
    func `Conditional resistance`() throws {
        try testCodable(
            json: """
            {
                "resist": [
                    "bludgeoning",
                    "piercing",
                    "slashing"
                ],
                "note": "from nonmagical attacks that aren't silvered",
                "cond": true
            }
            """,
            value: Creature.DamageResistance.conditional(
                [
                    .damage(.bludgeoning),
                    .damage(.piercing),
                    .damage(.slashing),
                ],
                note: "from nonmagical attacks that aren't silvered",
                conditional: true,
            ),
        )
    }

    @Test
    func `Conditional resistance with pre-note`() throws {
        try testCodable(
            json: """
            {
                "resist": [
                    "psychic",
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Creature.DamageResistance.conditional(
                [
                    .damage(.psychic),
                ],
                preNote: "While wearing tin foil hat:",
            ),
        )
    }

    @Test
    func `Recursive conditional resistance`() throws {
        try testCodable(
            json: """
            {
                "resist": [
                    "psychic",
                    {
                        "resist": [
                            "lightning"
                        ],
                        "note": "when grounded",
                        "cond": true
                    }
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Creature.DamageResistance.conditional(
                [
                    .damage(.psychic),
                    .conditional(
                        [
                            .damage(.lightning),
                        ],
                        note: "when grounded",
                        conditional: true,
                    ),
                ],
                preNote: "While wearing tin foil hat:",
            ),
        )
    }
}

struct CreatureDamageVulnerabilityCodableTests {
    @Test
    func `Damage vulnerability`() throws {
        try testCodable(
            json: """
            "necrotic"
            """,
            value: Creature.DamageVulnerability.damage(.necrotic),
        )
    }

    @Test
    func `Special damage vulnerability`() throws {
        try testCodable(
            json: """
            {
                "special": "vulnerable to custard damage"
            }
            """,
            value: Creature.DamageVulnerability.special("vulnerable to custard damage"),
        )
    }

    @Test
    func `Conditional vulnerability`() throws {
        try testCodable(
            json: """
            {
                "vulnerable": [
                    "piercing"
                ],
                "note": "from magic weapons wielded by good creatures",
                "cond": true
            }
            """,
            value: Creature.DamageVulnerability.conditional(
                [
                    .damage(.piercing),
                ],
                note: "from magic weapons wielded by good creatures",
                conditional: true,
            ),
        )
    }

    @Test
    func `Conditional vulnerability with pre-note`() throws {
        try testCodable(
            json: """
            {
                "vulnerable": [
                    "cold",
                ],
                "preNote": "While not wearing pants:"
            }
            """,
            value: Creature.DamageVulnerability.conditional(
                [
                    .damage(.cold),
                ],
                preNote: "While not wearing pants:",
            ),
        )
    }

    @Test
    func `Recursive conditional vulnerability`() throws {
        try testCodable(
            json: """
            {
                "vulnerable": [
                    "piercing",
                    {
                        "vulnerable": [
                            "psychic"
                        ],
                        "note": "while charmed by the attacker",
                        "cond": true
                    }
                ],
                "note": "from magic weapons wielded by good creatures",
                "cond": true
            }
            """,
            value: Creature.DamageVulnerability.conditional(
                [
                    .damage(.piercing),
                    .conditional(
                        [
                            .damage(.psychic),
                        ],
                        note: "while charmed by the attacker",
                        conditional: true,
                    ),
                ],
                note: "from magic weapons wielded by good creatures",
                conditional: true,
            ),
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

struct CreatureHitPointsCodableTests {
    @Test
    func `Hit points`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 12
            }
            """,
            value: Creature.HitPoints.hp(DiceNotation(.d8, count: 2, modifier: 3)),
        )
    }

    @Test
    func `Hit points with wrong average`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 14
            }
            """,
            value: Creature.HitPoints.hp(
                DiceNotation(.d8, count: 2, modifier: 3),
                givenAverage: 14,
            ),
        )
    }

    @Test
    func `Hit points with unparseable formula`() throws {
        try testCodable(
            json: """
            {
                "formula": "fixed",
                "average": 50
            }
            """,
            value: Creature.HitPoints.unrollable(formula: "fixed", average: 50),
        )
    }

    @Test
    func Special() throws {
        try testCodable(
            json: """
            {
                "special": "as summoner"
            }
            """,
            value: Creature.HitPoints.special("as summoner"),
        )
    }

    @Test
    func `Temporary hit points`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 12,
                "isTemporary": true
            }
            """,
            value: Creature.HitPoints.hp(DiceNotation(.d8, count: 2, modifier: 3), isTemporary: true),
        )
    }

    @Test
    func `Temporary special hit points`() throws {
        try testCodable(
            json: """
            {
                "special": "3 times your Druid level",
                "isTemporary": true
            }
            """,
            value: Creature.HitPoints.special("3 times your Druid level", isTemporary: true),
        )
    }
}

struct CreatureInitiativeCodableTests {
    @Test
    func `Initiative value`() throws {
        try testCodable(
            json: """
            {
                "initiative": 12
            }
            """,
            value: Creature.Initiative(
                initiative: 12,
            ),
        )
    }

    @Test
    func `Proficiency value`() throws {
        try testCodable(
            json: """
            {
                "proficiency": 1
            }
            """,
            value: Creature.Initiative(
                proficiency: .proficient,
            ),
        )
    }

    @Test
    func Advantage() throws {
        try testCodable(
            json: """
            {
                "advantageMode": "adv"
            }
            """,
            value: Creature.Initiative(
                advantage: .advantage,
            ),
        )
    }

    @Test
    func Disadvantage() throws {
        try testCodable(
            json: """
            {
                "advantageMode": "dis"
            }
            """,
            value: Creature.Initiative(
                advantage: .disadvantage,
            ),
        )
    }

    @Test
    func `Raw value`() throws {
        // This doesn't appear anywhere in the bestiary, but is valid in the schema.
        try testCodable(
            json: """
            12
            """,
            value: Creature.Initiative(
                initiative: 12,
            ),
        )
    }
}

struct CreaturePassiveCodableTests {
    @Test
    func `Passive score`() throws {
        try testCodable(
            json: """
            16
            """,
            value: Creature.Passive.score(16),
        )
    }

    @Test
    func `Special passive score`() throws {
        // Unlike other specials, this is just a string instead of an integer.
        try testCodable(
            json: """
            "can't see"
            """,
            value: Creature.Passive.special("can't see"),
        )
    }
}

struct CreatureSaveCodableTests {
    @Test
    func `Saving throws`() throws {
        try testCodable(
            json: """
            {
                "str": "+5",
                "con": "+3",
            }
            """,
            value: Creature.Save(
                str: "+5",
                con: "+3",
            ),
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

struct CreatureSkillSetCodableTests {
    @Test
    func `Skill set`() throws {
        try testCodable(
            json: """
            {
                "deception": "+5",
                "perception": "+4",
                "stealth": "+3"
            }
            """,
            value: Creature.SkillSet([
                .deception: "+5",
                .perception: "+4",
                .stealth: "+3",
            ]),
        )
    }

    @Test
    func `Skill set with choices`() throws {
        try testCodable(
            json: """
            {
                "deception": "+5",
                "perception": "+4",
                "other": [
                    {
                        "oneOf": {
                            "arcana": "+7",
                            "history": "+7",
                            "nature": "+7",
                            "religion": "+7"
                        }
                    }
                ]
            }
            """,
            value: Creature.SkillSet(
                [
                    .deception: "+5",
                    .perception: "+4",
                ],
                other: [
                    [
                        .arcana: "+7",
                        .history: "+7",
                        .nature: "+7",
                        .religion: "+7",
                    ],
                ],
            ),
        )
    }

    @Test
    func `Special skill set`() throws {
        try testCodable(
            json: """
            {
                "special": "You have proficiency in {@skill Stealth|XPHB}."
            }
            """,
            value: Creature.SkillSet(special: "You have proficiency in {@skill Stealth|XPHB}."),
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
