//
//  Boon+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BoonCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "boon": [
                {
                    "name": "Boon of Paperwork",
                    "source": "HB",
                    "_copy": {
                        "name": "Demonic Boon of Orcus",
                        "source": "MTF",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It has a newsletter."}
                        }
                    }
                },
                {
                    "name": "Demonic Boon of Orcus",
                    "source": "MTF",
                    "page": 32,
                    "type": "Demonic",
                    "signatureSpells": {"entry": "{@spell animate dead}"},
                    "entries": ["The dead rise."]
                }
            ]
        }
        """#
        let boons = try JSONDecoder().decode(
            CultsAndBoons.self,
            from: Data(json.utf8),
            configuration: CultsAndBoons.emptyConfiguration(editions: [:]),
        ).boons
        #expect(boons == [
            Boon(
                name: "Boon of Paperwork",
                source: "HB",
                copyOf: "Demonic Boon of Orcus|MTF",
                type: .demonic,
                signatureSpells: "{@spell animate dead}",
                entries: ["The dead rise.", "It has a newsletter."],
            ),
            Boon(
                name: "Demonic Boon of Orcus",
                source: "MTF",
                page: 32,
                type: .demonic,
                signatureSpells: "{@spell animate dead}",
                entries: ["The dead rise."],
            ),
        ])
    }

    @Test
    func `Copy of a boon in another file needs its parent`() throws {
        let json = #"""
        {
            "boon": [
                {"name": "Boon of Paperwork", "source": "HB", "_copy": {"name": "Demonic Boon of Orcus", "source": "MTF"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.boon: ["Demonic Boon of Orcus|MTF"]])) {
            try JSONDecoder().decode(
                CultsAndBoons.self,
                from: data,
                configuration: CultsAndBoons.emptyConfiguration(editions: [:]),
            )
        }

        let parent = Boon(name: "Demonic Boon of Orcus", source: "MTF", type: .demonic, entries: ["The dead rise."])
        var configuration = CultsAndBoons.emptyConfiguration(editions: [:])
        CultsAndBoons(boons: [parent]).addParents(to: &configuration)
        let boons = try JSONDecoder()
            .decode(CultsAndBoons.self, from: data, configuration: configuration)
            .boons
        #expect(boons.map(\.entries) == [parent.entries])
        #expect(boons.map(\.copyOf) == [parent.uid])
    }
}
