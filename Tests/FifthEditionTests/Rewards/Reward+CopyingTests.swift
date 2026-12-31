//
//  Reward+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RewardCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "reward": [
                {
                    "name": "Charm of Greater Heroism",
                    "source": "HB",
                    "rarity": "rare",
                    "_copy": {
                        "name": "Charm of Heroism",
                        "source": "DMG",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "You also feel great."}
                        }
                    }
                },
                {
                    "name": "Charm of Heroism",
                    "source": "DMG",
                    "page": 228,
                    "type": "Charm",
                    "entries": ["You feel good."],
                    "seeAlsoFacility": ["arcane study|xdmg"]
                }
            ]
        }
        """#
        let rewards = try JSONDecoder().decode(
            Rewards.self,
            from: Data(json.utf8),
            configuration: Rewards.emptyConfiguration(editions: [:]),
        ).rewards
        #expect(rewards == [
            Reward(
                name: "Charm of Greater Heroism",
                source: "HB",
                copyOf: "Charm of Heroism|DMG",
                type: .charm,
                rarity: .rare,
                entries: ["You feel good.", "You also feel great."],
                seeAlsoFacilities: ["arcane study|xdmg"],
            ),
            Reward(
                name: "Charm of Heroism",
                source: "DMG",
                page: 228,
                type: .charm,
                entries: ["You feel good."],
                seeAlsoFacilities: ["arcane study|xdmg"],
            ),
        ])
    }

    @Test
    func `Copy of a reward in another file needs its parent`() throws {
        let json = #"""
        {
            "reward": [
                {"name": "Vigor", "source": "HB", "_copy": {"name": "Charm of Vitality", "source": "DMG"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.reward: ["Charm of Vitality|DMG"]])) {
            try JSONDecoder().decode(Rewards.self, from: data, configuration: Rewards.emptyConfiguration(editions: [:]))
        }

        let parent = Reward(name: "Charm of Vitality", source: "DMG", type: .charm, entries: [])
        var configuration = Rewards.emptyConfiguration(editions: [:])
        Rewards(rewards: [parent]).addParents(to: &configuration)
        let rewards = try JSONDecoder().decode(Rewards.self, from: data, configuration: configuration).rewards
        #expect(rewards.map(\.type) == [parent.type])
        #expect(rewards.map(\.copyOf) == [parent.uid])
    }
}
