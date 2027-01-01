//
//  Spell+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellCopyingTests {
    /// Spell that the others copy.
    static let fireball = Spell(
        name: "Fireball",
        source: "PHB",
        page: 241,
        level: 3,
        school: .evocation,
        castingTime: [ActivationTime(.action, number: 1)],
        range: EffectRange(.point, distance: .feet(150)),
        components: [.verbal, .somatic],
        duration: [EffectDuration(.instant)],
        entries: ["Everything explodes."],
        entriesHigherLevel: ["More of it explodes."],
        damageInflict: [.fire],
    )

    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "spell": [
                {
                    "name": "Frostball",
                    "source": "HB",
                    "level": 4,
                    "damageInflict": ["cold"],
                    "_copy": {
                        "name": "Fireball",
                        "source": "PHB",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It is cold."},
                            "entriesHigherLevel": {"mode": "prependArr", "items": "It gets colder."}
                        }
                    }
                },
                {
                    "name": "Fireball",
                    "source": "PHB",
                    "page": 241,
                    "level": 3,
                    "school": "V",
                    "time": [{"number": 1, "unit": "action"}],
                    "range": {"type": "point", "distance": {"type": "feet", "amount": 150}},
                    "components": {"v": true, "s": true},
                    "duration": [{"type": "instant"}],
                    "entries": ["Everything explodes."],
                    "entriesHigherLevel": ["More of it explodes."],
                    "damageInflict": ["fire"]
                }
            ]
        }
        """#
        let spells = try JSONDecoder().decode(
            Spells.self,
            from: Data(json.utf8),
            configuration: Spells.emptyConfiguration(editions: [:]),
        )

        var frostball = Self.fireball
        frostball.name = "Frostball"
        frostball.source = "HB"
        frostball.page = nil
        frostball.copyOf = "Fireball|PHB"
        frostball.level = 4
        frostball.entries = ["Everything explodes.", "It is cold."]
        frostball.entriesHigherLevel = ["It gets colder.", "More of it explodes."]
        frostball.damageInflict = [.cold]
        #expect(spells.spells == [frostball, Self.fireball])
    }

    @Test
    func `Copy of a spell in another file needs its parent`() throws {
        let json = #"{"spell": [{"name": "Boom", "source": "HB", "_copy": {"name": "Fireball", "source": "PHB"}}]}"#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.spell: ["Fireball|PHB"]])) {
            try JSONDecoder().decode(Spells.self, from: data, configuration: Spells.emptyConfiguration(editions: [:]))
        }

        let spells = try JSONDecoder().decode(
            Spells.self,
            from: data,
            configuration: Spells.DecodingConfiguration(
                spells: CopyDecodingConfiguration([Self.fireball.uid: Self.fireball], editions: [:]),
            ),
        )
        #expect(spells.spells.first?.level == 3)
        #expect(spells.spells.first?.entries == Self.fireball.entries)
        #expect(spells.spells.first?.copyOf == Self.fireball.uid)
    }

    @Test
    func `Spell that is not a copy needs its level`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spell.self, from: Data(#"""
            {
                "name": "Fireball",
                "source": "PHB",
                "school": "V",
                "time": [{"number": 1, "unit": "action"}],
                "range": {"type": "point", "distance": {"type": "feet", "amount": 150}},
                "duration": [{"type": "instant"}],
                "entries": ["Everything explodes."]
            }
            """#.utf8))
        }
    }
}
