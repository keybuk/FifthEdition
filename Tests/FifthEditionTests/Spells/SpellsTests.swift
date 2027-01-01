//
//  SpellsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Testing
@testable import FifthEdition

struct SpellsCodableTests {
    @Test
    func `Spells and fluff`() throws {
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
                ],
                "spellFluff": [
                    {
                        "name": "Fireball",
                        "source": "XPHB",
                        "entries": [
                            "It starts as a streak."
                        ]
                    }
                ]
            }
            """,
            value: Spells(
                [
                    Spell(
                        name: "Acid Splash",
                        source: "XPHB",
                        level: 0,
                        school: .evocation,
                        castingTime: [ActivationTime(.action, number: 1)],
                        range: EffectRange(.point, distance: .feet(60)),
                        duration: [EffectDuration(.instant)],
                        entries: [],
                    ),
                    Spell(
                        name: "Fireball",
                        source: "XPHB",
                        level: 3,
                        school: .evocation,
                        castingTime: [ActivationTime(.action, number: 1)],
                        range: EffectRange(.point, distance: .feet(150)),
                        duration: [EffectDuration(.instant)],
                        entries: [],
                    ),
                ],
                fluff: [Fluff(name: "Fireball", source: "XPHB", entries: ["It starts as a streak."])],
            ),
        )
    }

    @Test
    func `Spells from array literal`() {
        let spell = Spell(
            name: "Fireball",
            source: "XPHB",
            level: 3,
            school: .evocation,
            castingTime: [ActivationTime(.action, number: 1)],
            range: EffectRange(.point, distance: .feet(150)),
            duration: [EffectDuration(.instant)],
            entries: [],
        )
        let spells: Spells = [spell]
        #expect(spells.spells == [spell])
        #expect(spells.meta == nil)
    }
}
