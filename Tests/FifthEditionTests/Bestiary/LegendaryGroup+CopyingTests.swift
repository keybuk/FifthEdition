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
        #expect(legendaryGroups.legendaryGroups == [
            LegendaryGroup(
                "Bel",
                source: "CoA",
                page: 234,
                copyOf: "Archdevil|CoA",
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

struct LegendaryGroupVersionsTests {
    @Test
    func `Version applies its template`() throws {
        let data = Data(#"""
        {
            "legendaryGroup": [{
                "name": "Amethyst Dragon",
                "source": "FTD",
                "page": 168,
                "lairActions": ["Crystals hum."],
                "regionalEffects": ["Gems glow."],
                "_versions": [{
                    "name": "Shadow Dragon (Amethyst Dragon)",
                    "source": "FTD",
                    "_templates": [{"name": "Shadow Dragon", "source": "FTD"}]
                }]
            }]
        }
        """#.utf8)
        let template = LegendaryGroupTemplate(
            "Shadow Dragon",
            source: "FTD",
            changes: LegendaryGroup.Change(
                lairActions: [.append(["The light goes out."])],
                regionalEffects: [.append(["Despair broods."])],
            ),
        )
        let parent = LegendaryGroup(
            "Amethyst Dragon",
            source: "FTD",
            page: 168,
            versions: ["Shadow Dragon (Amethyst Dragon)|FTD"],
            lairActions: ["Crystals hum."],
            regionalEffects: ["Gems glow."],
        )
        #expect(try JSONDecoder().decode(
            LegendaryGroups.self,
            from: data,
            configuration: CopyDecodingConfiguration(templates: [template.uid: template], editions: [:]),
        ).legendaryGroups == [
            parent,
            LegendaryGroup(
                "Shadow Dragon (Amethyst Dragon)",
                source: "FTD",
                page: 168,
                versionOf: parent.uid,
                lairActions: ["Crystals hum.", "The light goes out."],
                regionalEffects: ["Gems glow.", "Despair broods."],
            ),
        ])

        // Without the template, there is no version.
        #expect(try JSONDecoder().decode(LegendaryGroups.self, from: data).legendaryGroups == [parent])
        #expect(throws: UnresolvedCopiesError(templates: [template.uid])) {
            try JSONDecoder().decode(
                LegendaryGroups.self,
                from: data,
                configuration: CopyDecodingConfiguration(editions: [:]),
            )
        }
    }
}
