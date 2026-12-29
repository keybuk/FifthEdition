//
//  SpellTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Testing
@testable import FifthEdition

struct SpellCodableTests {
    @Test
    func `Minimal spell`() throws {
        try testCodable(
            json: """
            {
                "name": "Acid Splash",
                "source": "XPHB",
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": []
            }
            """,
            value: Spell(
                name: "Acid Splash",
                source: "XPHB",
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                duration: [EffectDuration(.instant)],
                entries: [],
            ),
        )
    }

    @Test
    func `Spell that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Base Splash",
                "source": "HB",
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [],
                "_copyOf": {
                    "name": "Acid Splash",
                    "source": "XPHB"
                }
            }
            """,
            value: Spell(
                name: "Base Splash",
                source: "HB",
                copyOf: "Acid Splash|XPHB",
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                duration: [EffectDuration(.instant)],
                entries: [],
            ),
        )
    }

    @Test
    func `Typical spell`() throws {
        try testCodable(
            json: """
            {
                "name": "Acid Splash",
                "source": "XPHB",
                "page": 239,
                "srd52": true,
                "basicRules2024": true,
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "components": {
                    "v": true,
                    "s": true
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [
                    "You create an acidic bubble at a point within range."
                ],
                "entriesHigherLevel": [
                    {
                        "type": "entries",
                        "name": "Cantrip Upgrade",
                        "entries": [
                            "The damage increases by {@damage 1d6} when you reach level 5."
                        ]
                    }
                ],
                "scalingLevelDice": {
                    "label": "Acid damage",
                    "scaling": {
                        "1": "1d6",
                        "5": "2d6",
                        "11": "3d6",
                        "17": "4d6"
                    }
                },
                "damageInflict": [
                    "acid"
                ],
                "savingThrow": [
                    "dexterity"
                ],
                "miscTags": [
                    "SCL"
                ],
                "areaTags": [
                    "MT"
                ]
            }
            """,
            value: Spell(
                name: "Acid Splash",
                source: "XPHB",
                page: 239,
                srd52: .present,
                basicRules2024: .present,
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                components: [.verbal, .somatic],
                duration: [EffectDuration(.instant)],
                entries: ["You create an acidic bubble at a point within range."],
                entriesHigherLevel: [
                    .entries(.init(
                        name: "Cantrip Upgrade",
                        entries: ["The damage increases by {@damage 1d6} when you reach level 5."],
                    )),
                ],
                damageInflict: [.acid],
                savingThrow: [.dexterity],
                areaTags: [.multipleTargets],
                miscTags: [.scalingEffects],
                leveledDice: [
                    .init(label: "Acid damage", scaling: [
                        1: .dice(.d6),
                        5: 2 * .d6,
                        11: 3 * .d6,
                        17: 4 * .d6,
                    ]),
                ],
            ),
        )
    }

    @Test
    func `Ritual concentration spell`() throws {
        try testCodable(
            json: """
            {
                "name": "Detect Magic",
                "source": "XPHB",
                "level": 1,
                "school": "D",
                "meta": {
                    "ritual": true
                },
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "emanation",
                    "distance": {
                        "type": "feet",
                        "amount": 30
                    }
                },
                "components": {
                    "v": true,
                    "s": true,
                    "m": "a bit of fleece",
                    "r": true
                },
                "duration": [
                    {
                        "type": "timed",
                        "duration": {
                            "type": "minute",
                            "amount": 10,
                            "upTo": true
                        },
                        "concentration": true
                    }
                ],
                "entries": []
            }
            """,
            value: Spell(
                name: "Detect Magic",
                source: "XPHB",
                level: 1,
                school: .divination,
                canBeRitual: true,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.emanation, distance: .feet(30)),
                components: [.verbal, .somatic, .material("a bit of fleece"), .royalty],
                duration: [
                    EffectDuration(.timed(0...10, .minute), isConcentration: true),
                ],
                entries: [],
            ),
        )
    }

    @Test
    func `Multiple scaling level dice`() throws {
        try testCodable(
            json: """
            {
                "name": "Toll the Dead",
                "source": "XPHB",
                "level": 0,
                "school": "N",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [],
                "scalingLevelDice": [
                    {
                        "label": "Necrotic damage",
                        "scaling": {
                            "1": "1d8",
                            "5": "2d8"
                        }
                    },
                    {
                        "label": "Necrotic damage (damaged target)",
                        "scaling": {
                            "1": "1d12",
                            "5": "2d12"
                        }
                    }
                ]
            }
            """,
            value: Spell(
                name: "Toll the Dead",
                source: "XPHB",
                level: 0,
                school: .necromancy,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                duration: [EffectDuration(.instant)],
                entries: [],
                leveledDice: [
                    .init(label: "Necrotic damage", scaling: [1: .dice(.d8), 5: 2 * .d8]),
                    .init(
                        label: "Necrotic damage (damaged target)",
                        scaling: [1: .dice(.d12), 5: 2 * .d12],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Scaling level dice with spellcasting modifier`() throws {
        try testCodable(
            json: """
            {
                "name": "Green-Flame Blade",
                "source": "TCE",
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "self"
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [],
                "scalingLevelDice": {
                    "label": "Fire damage to secondary creature",
                    "scaling": {
                        "1": "{{spellcasting_mod}}",
                        "5": "1d8 + {{spellcasting_mod}}"
                    }
                }
            }
            """,
            value: Spell(
                name: "Green-Flame Blade",
                source: "TCE",
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .caster),
                duration: [EffectDuration(.instant)],
                entries: [],
                leveledDice: [
                    .init(label: "Fire damage to secondary creature", scaling: [
                        1: .variable(.spellcastingModifier),
                        5: .d8 + .variable(.spellcastingModifier),
                    ]),
                ],
            ),
        )
    }

    @Test
    func `Tags`() throws {
        try testCodable(
            json: """
            {
                "name": "Example",
                "source": "XPHB",
                "level": 3,
                "school": "A",
                "subschools": [
                    "contaminated"
                ],
                "time": [
                    {
                        "number": 1,
                        "unit": "minute"
                    }
                ],
                "range": {
                    "type": "special"
                },
                "duration": [
                    {
                        "type": "special"
                    }
                ],
                "entries": [],
                "damageResist": [
                    "fire"
                ],
                "damageImmune": [
                    "cold"
                ],
                "damageVulnerable": [
                    "thunder"
                ],
                "conditionInflict": [
                    "charmed"
                ],
                "conditionImmune": [
                    "frightened"
                ],
                "abilityCheck": [
                    "strength"
                ],
                "spellAttack": [
                    "M",
                    "R"
                ],
                "affectsCreatureType": [
                    "undead"
                ],
                "legacy": true,
                "hasFluff": true,
                "hasFluffImages": true,
                "alias": [
                    "Other Name"
                ],
                "referenceSources": [
                    "PHB"
                ],
                "reprintedAs": [
                    "Example|XPHB"
                ]
            }
            """,
            value: Spell(
                name: "Example",
                alias: ["Other Name"],
                source: "XPHB",
                isLegacy: true,
                referenceSources: ["PHB"],
                reprintedAs: ["Example|XPHB"],
                level: 3,
                school: .abjuration,
                subschools: [.contaminated],
                castingTime: [ActivationTime(.minute, number: 1)],
                range: EffectRange(.special),
                duration: [EffectDuration(.special)],
                entries: [],
                damageResist: [.fire],
                damageImmune: [.cold],
                damageVulnerable: [.thunder],
                conditionInflict: [.charmed],
                conditionImmune: [.frightened],
                abilityCheck: [.strength],
                spellAttack: [.melee, .ranged],
                affectsCreatureType: [.undead],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
