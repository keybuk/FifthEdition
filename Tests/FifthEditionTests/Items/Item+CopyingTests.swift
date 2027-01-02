//
//  Item+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes the rest`() throws {
        let json = #"""
        {
            "item": [
                {
                    "name": "Doombringer (True State)",
                    "source": "HB",
                    "dmg1": "2d8",
                    "bonusWeapon": "+3",
                    "charges": 5,
                    "_copy": {
                        "name": "Doombringer",
                        "source": "HB",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It is hungry."},
                            "property": {"mode": "appendIfNotExistsArr", "items": ["Evo|AU"]},
                            "weight": "remove",
                            "reqAttune": "remove"
                        }
                    }
                },
                {
                    "name": "Doombringer",
                    "source": "HB",
                    "page": 12,
                    "type": "M|XPHB",
                    "sword": true,
                    "weight": 6,
                    "reqAttune": true,
                    "property": ["2H|XPHB"],
                    "dmg1": "2d6",
                    "dmgType": "S",
                    "bonusWeapon": "+1",
                    "bonusAc": "+1",
                    "charges": 3,
                    "recharge": "dawn",
                    "tier": "major",
                    "customProperties": {"Maker": "Nobody"},
                    "entries": ["It hums."]
                }
            ]
        }
        """#
        let items = try JSONDecoder().decode(
            Items.self,
            from: Data(json.utf8),
            configuration: Items.emptyConfiguration(editions: [:]),
        )

        #expect(items.items.first == Item(
            name: "Doombringer (True State)",
            source: "HB",
            copyOf: "Doombringer|HB",
            classification: .init(type: Sourced(.meleeWeapon, source: "XPHB"), kinds: [.sword]),
            damage: .init(roll: 2 * .d8, type: .slashing),
            properties: .init(values: [Sourced(.evolvingItem, source: "AU"), Sourced(.twoHanded, source: "XPHB")]),
            charges: .init(maximum: 5, recharge: .dawn),
            bonuses: [.armorClass: 1, .weapons: 3],
            customProperties: ["Maker": "Nobody"],
            entries: ["It hums.", "It is hungry."],
        ))
    }

    @Test
    func `Copy that removes only some of a value`() throws {
        let json = #"""
        {
            "item": [
                {
                    "name": "Spent Wand",
                    "source": "HB",
                    "_copy": {
                        "name": "Wand",
                        "source": "HB",
                        "_mod": {
                            "recharge": "remove",
                            "rechargeAmount": "remove"
                        }
                    }
                },
                {
                    "name": "Wand",
                    "source": "HB",
                    "charges": 7,
                    "recharge": "dawn",
                    "rechargeAmount": 1
                }
            ]
        }
        """#
        let items = try JSONDecoder().decode(
            Items.self,
            from: Data(json.utf8),
            configuration: Items.emptyConfiguration(editions: [:]),
        )

        #expect(items.items.first?.charges == Item.Charges(maximum: 7))
    }

    @Test
    func `Copy takes the parts of armor that it leaves out`() throws {
        let json = #"""
        {
            "item": [
                {
                    "name": "Scale",
                    "source": "HB",
                    "type": "MA",
                    "ac": 14,
                    "strength": "12",
                    "stealth": true
                },
                {
                    "name": "Heavier Scale",
                    "source": "HB",
                    "strength": "15",
                    "_copy": {"name": "Scale", "source": "HB"}
                },
                {
                    "name": "Better Scale",
                    "source": "HB",
                    "ac": 15,
                    "_copy": {"name": "Scale", "source": "HB"}
                },
                {
                    "name": "Solid Scale",
                    "source": "HB",
                    "type": "HA",
                    "_copy": {"name": "Scale", "source": "HB"}
                }
            ]
        }
        """#
        let items = try JSONDecoder().decode(
            Items.self,
            from: Data(json.utf8),
            configuration: Items.emptyConfiguration(editions: [:]),
        )

        #expect(items.items.map(\.armor) == [
            .init(armorClass: 14, category: .medium, hasStealthDisadvantage: true, strength: 12),
            .init(armorClass: 14, category: .medium, hasStealthDisadvantage: true, strength: 15),
            .init(armorClass: 15, category: .medium, hasStealthDisadvantage: true, strength: 12),
            .init(armorClass: 14, category: .heavy, hasStealthDisadvantage: true, strength: 12),
        ])
    }

    @Test
    func `Copy of an item in another file needs its parent`() throws {
        let json = #"{"item": [{"name": "Shiv", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB"}}]}"#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.item: ["Dagger|PHB"]])) {
            try JSONDecoder().decode(Items.self, from: data, configuration: Items.DecodingConfiguration(editions: [:]))
        }

        let parent = Item(name: "Dagger", source: "PHB", weight: .pounds(1))
        let items = try JSONDecoder().decode(
            Items.self,
            from: data,
            configuration: Items.DecodingConfiguration(
                items: .init([parent.uid: parent], editions: [:]),
                groups: .init(editions: [:]),
            ),
        )
        #expect(items.items.first?.weight == parent.weight)
        #expect(items.items.first?.copyOf == parent.uid)
    }

    @Test
    func `Missing parents of items and groups are listed together`() {
        let json = #"""
        {
            "item": [{"name": "Shiv", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB"}}],
            "itemGroup": [{"name": "Shivs", "source": "HB", "_copy": {"name": "Daggers", "source": "PHB"}}]
        }
        """#
        #expect(throws: UnresolvedCopiesError([.item: ["Dagger|PHB"], .itemGroup: ["Daggers|PHB"]])) {
            try JSONDecoder().decode(
                Items.self,
                from: Data(json.utf8),
                configuration: Items.DecodingConfiguration(editions: [:]),
            )
        }
    }
}
