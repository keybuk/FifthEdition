//
//  RewardsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct RewardsCodableTests {
    @Test
    func `Rewards with rewards and fluff`() throws {
        try testCodable(
            json: """
            {
                "reward": [
                    {
                        "name": "Charm of Heroism",
                        "source": "DMG",
                        "type": "Charm",
                        "entries": []
                    }
                ],
                "rewardFluff": [
                    {
                        "name": "Charm of Heroism",
                        "source": "DMG",
                        "entries": [
                            "Some courage required."
                        ]
                    }
                ]
            }
            """,
            value: Rewards(
                rewards: [Reward(name: "Charm of Heroism", source: "DMG", type: .charm, entries: [])],
                fluff: [Fluff(name: "Charm of Heroism", source: "DMG", entries: ["Some courage required."])],
            ),
        )
    }
}
