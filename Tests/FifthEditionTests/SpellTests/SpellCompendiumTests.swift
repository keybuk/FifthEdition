//
//  SpellCompendiumTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellCompendiumCodableTests {
    @Test
    func `Compendium with spells`() throws {
        try testCodable(
            json: """
            {
                "spell": [
                    {
                        "name": "Acid Splash",
                        "source": "XPHB",
                        "level": 0,
                        "school": "V",
                        "time": [ { "number": 1, "unit": "action" } ],
                        "range": { "type": "point", "distance": { "type": "feet", "amount": 60 } },
                        "duration": [ { "type": "instant" } ],
                        "entries": []
                    },
                    {
                        "name": "Fireball",
                        "source": "XPHB",
                        "level": 3,
                        "school": "V",
                        "time": [ { "number": 1, "unit": "action" } ],
                        "range": { "type": "point", "distance": { "type": "feet", "amount": 150 } },
                        "duration": [ { "type": "instant" } ],
                        "entries": []
                    }
                ]
            }
            """,
            value: SpellCompendium(
                spell: [
                    Spell(
                        name: "Acid Splash",
                        source: "XPHB",
                        level: 0,
                        school: .evocation,
                        time: [ActivationTime(.action, number: 1)],
                        range: Spell.Range(.point, distance: .init(.feet, amount: 60)),
                        duration: [EffectDuration(.instant)],
                        entries: [],
                    ),
                    Spell(
                        name: "Fireball",
                        source: "XPHB",
                        level: 3,
                        school: .evocation,
                        time: [ActivationTime(.action, number: 1)],
                        range: Spell.Range(.point, distance: .init(.feet, amount: 150)),
                        duration: [EffectDuration(.instant)],
                        entries: [],
                    ),
                ],
            ),
        )
    }
}

struct SpellSourcesCodableTests {
    @Test
    func `Spell sources`() throws {
        try testCodable(
            json: """
            {
                "PHB": {
                    "Fireball": {
                        "class": [
                            {
                                "name": "Sorcerer",
                                "source": "PHB"
                            },
                            {
                                "name": "Wizard",
                                "source": "PHB"
                            }
                        ],
                        "classVariant": [
                            {
                                "name": "Artificer",
                                "source": "TCE",
                                "definedInSource": "TCE"
                            }
                        ]
                    }
                },
                "XPHB": {
                    "Fireball": {
                        "class": [
                            {
                                "name": "Wizard",
                                "source": "XPHB"
                            }
                        ]
                    }
                }
            }
            """,
            value: SpellSources([
                "PHB": [
                    "Fireball": .init(
                        classes: [.init(name: "Sorcerer", source: "PHB"), .init(name: "Wizard", source: "PHB")],
                        classVariants: [.init(name: "Artificer", source: "TCE", definedInSource: "TCE")],
                    ),
                ],
                "XPHB": [
                    "Fireball": .init(classes: [.init(name: "Wizard", source: "XPHB")]),
                ],
            ]),
        )
    }
}
