//
//  LegendaryGroup+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct LegendaryGroupCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "legendaryGroup": [
                {
                    "name": "Bel",
                    "source": "CoA",
                    "page": 234,
                    "_copy": {
                        "name": "Archdevil",
                        "source": "CoA",
                        "_mod": {
                            "lairActions": {"mode": "prependArr", "items": "Walls of fire turn to stone."}
                        }
                    }
                },
                {
                    "name": "Archdevil",
                    "source": "CoA",
                    "page": 214,
                    "lairActions": ["The archdevil casts a spell."],
                    "regionalEffects": ["The land is corrupted."]
                }
            ]
        }
        """#
        let legendaryGroups = try JSONDecoder().decode(LegendaryGroups.self, from: Data(json.utf8))
        #expect(legendaryGroups.legendaryGroup == [
            LegendaryGroup(
                "Bel",
                copyOf: "Archdevil|CoA",
                source: "CoA",
                page: 234,
                lairActions: ["Walls of fire turn to stone.", "The archdevil casts a spell."],
                regionalEffects: ["The land is corrupted."],
            ),
            LegendaryGroup(
                "Archdevil",
                source: "CoA",
                page: 214,
                lairActions: ["The archdevil casts a spell."],
                regionalEffects: ["The land is corrupted."],
            ),
        ])
    }
}
