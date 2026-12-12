//
//  Spell+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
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
                time: [ActivationTime(.action, number: 1)],
                range: Spell.Range(.point, distance: .init(.feet, amount: 60)),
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
                inSrd52: .present(true),
                inBasicRules2024: true,
                level: 0,
                school: .evocation,
                time: [ActivationTime(.action, number: 1)],
                range: Spell.Range(.point, distance: .init(.feet, amount: 60)),
                components: .init(isVerbal: true, isSomatic: true),
                duration: [EffectDuration(.instant)],
                entries: ["You create an acidic bubble at a point within range."],
                entriesHigherLevel: [
                    .entries(.init(
                        name: "Cantrip Upgrade",
                        entries: ["The damage increases by {@damage 1d6} when you reach level 5."],
                    )),
                ],
                scalingLevelDice: [
                    .init(label: "Acid damage", scaling: [1: "1d6", 5: "2d6", 11: "3d6", 17: "4d6"]),
                ],
                damageInflict: [.acid],
                savingThrow: [.dexterity],
                areaTags: [.multipleTargets],
                miscTags: [.scalingEffects],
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
                    "s": true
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
                properties: .init(isRitual: true),
                time: [ActivationTime(.action, number: 1)],
                range: Spell.Range(.emanation, distance: .init(.feet, amount: 30)),
                components: .init(isVerbal: true, isSomatic: true),
                duration: [
                    EffectDuration(.timed, duration: .init(.minute, amount: 10, upTo: true), isConcentration: true),
                ],
                entries: [],
            ),
        )
    }

    @Test
    func `Reaction time with condition`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "reaction",
                "condition": "which you take when you see a creature casting a spell",
                "note": "a note"
            }
            """,
            value: ActivationTime(
                .reaction,
                number: 1,
                condition: "which you take when you see a creature casting a spell",
                note: "a note",
            ),
        )
    }

    @Test
    func `Bonus action time`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "bonus"
            }
            """,
            value: ActivationTime(.bonusAction, number: 1),
        )
    }

    @Test
    func `Permanent duration`() throws {
        try testCodable(
            json: """
            {
                "type": "permanent",
                "ends": [
                    "dispel",
                    "trigger"
                ],
                "condition": "until dispelled"
            }
            """,
            value: EffectDuration(.permanent, ends: [.dispel, .trigger], condition: "until dispelled"),
        )
    }

    @Test
    func `Self and special range`() throws {
        try testCodable(
            json: """
            {
                "type": "point",
                "distance": {
                    "type": "self"
                }
            }
            """,
            value: Spell.Range(.point, distance: .init(.caster)),
        )
        try testCodable(
            json: """
            {
                "type": "special"
            }
            """,
            value: Spell.Range(.special),
        )
    }

    @Test
    func `Material component flag`() throws {
        try testCodable(
            json: """
            {
                "v": true,
                "m": true,
                "r": true
            }
            """,
            value: Spell.Components(isVerbal: true, material: .required(true), isRoyalty: true),
        )
    }

    @Test
    func `Material component text`() throws {
        try testCodable(
            json: """
            {
                "s": true,
                "m": "a bit of fleece"
            }
            """,
            value: Spell.Components(isSomatic: true, material: .text("a bit of fleece")),
        )
    }

    @Test
    func `Material component with cost`() throws {
        try testCodable(
            json: """
            {
                "m": {
                    "text": "gold dust worth 25+ GP, which the spell consumes",
                    "cost": 2500,
                    "consume": true
                }
            }
            """,
            value: Spell.Components(
                material: .detail(
                    "gold dust worth 25+ GP, which the spell consumes",
                    cost: 2500,
                    consume: .consumed(true),
                ),
            ),
        )
    }

    @Test
    func `Material component optionally consumed`() throws {
        try testCodable(
            json: """
            {
                "m": {
                    "text": "a diamond worth 300+ GP",
                    "consume": "optional"
                }
            }
            """,
            value: Spell.Components(material: .detail("a diamond worth 300+ GP", consume: .optional)),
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
                time: [ActivationTime(.action, number: 1)],
                range: Spell.Range(.point, distance: .init(.feet, amount: 60)),
                duration: [EffectDuration(.instant)],
                entries: [],
                scalingLevelDice: [
                    .init(label: "Necrotic damage", scaling: [1: "1d8", 5: "2d8"]),
                    .init(label: "Necrotic damage (damaged target)", scaling: [1: "1d12", 5: "2d12"]),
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
                referenceSources: ["PHB"],
                isLegacy: true,
                reprintedAs: [Reprint(uid: "Example|XPHB")],
                level: 3,
                school: .abjuration,
                subschools: [.contaminated],
                time: [ActivationTime(.minute, number: 1)],
                range: Spell.Range(.special),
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
