//
//  Cult+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CultCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "cult": [
                {
                    "name": "Cult of Paperwork",
                    "source": "HB",
                    "_copy": {
                        "name": "Cult of Orcus",
                        "source": "MPMM",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It has a newsletter."}
                        }
                    }
                },
                {
                    "name": "Cult of Orcus",
                    "source": "MPMM",
                    "page": 233,
                    "type": "Demonic",
                    "goal": {"entry": "Undeath."},
                    "entries": ["The dead rise."]
                }
            ]
        }
        """#
        let cults = try JSONDecoder().decode(
            CultsAndBoons.self,
            from: Data(json.utf8),
            configuration: CultsAndBoons.emptyConfiguration(editions: [:]),
        ).cults
        #expect(cults == [
            Cult(
                name: "Cult of Paperwork",
                source: "HB",
                copyOf: "Cult of Orcus|MPMM",
                type: .demonic,
                goal: "Undeath.",
                entries: ["The dead rise.", "It has a newsletter."],
            ),
            Cult(
                name: "Cult of Orcus",
                source: "MPMM",
                page: 233,
                type: .demonic,
                goal: "Undeath.",
                entries: ["The dead rise."],
            ),
        ])
    }

    @Test
    func `Copy of a cult in another file needs its parent`() throws {
        let json = #"""
        {
            "cult": [
                {"name": "Cult of Paperwork", "source": "HB", "_copy": {"name": "Cult of Orcus", "source": "MPMM"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.cult: ["Cult of Orcus|MPMM"]])) {
            try JSONDecoder().decode(
                CultsAndBoons.self,
                from: data,
                configuration: CultsAndBoons.emptyConfiguration(editions: [:]),
            )
        }

        let parent = Cult(name: "Cult of Orcus", source: "MPMM", type: .demonic, entries: ["The dead rise."])
        var configuration = CultsAndBoons.emptyConfiguration(editions: [:])
        CultsAndBoons(cults: [parent]).addParents(to: &configuration)
        let cults = try JSONDecoder()
            .decode(CultsAndBoons.self, from: data, configuration: configuration)
            .cults
        #expect(cults.map(\.entries) == [parent.entries])
        #expect(cults.map(\.copyOf) == [parent.uid])
    }
}
