//
//  CultsAndBoonsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CultsAndBoonsCodableTests {
    @Test
    func `Cults and boons with cults and boons`() throws {
        try testCodable(
            json: """
            {
                "cult": [
                    {
                        "name": "Cult of Orcus",
                        "source": "MPMM",
                        "type": "Demonic",
                        "entries": []
                    }
                ],
                "boon": [
                    {
                        "name": "Demonic Boon of Orcus",
                        "source": "MTF",
                        "type": "Demonic",
                        "entries": []
                    }
                ]
            }
            """,
            value: CultsAndBoons(
                cults: [Cult(name: "Cult of Orcus", source: "MPMM", type: .demonic, entries: [])],
                boons: [Boon(name: "Demonic Boon of Orcus", source: "MTF", type: .demonic, entries: [])],
            ),
        )
    }

    @Test
    func `Missing parents of cults and boons are reported together`() {
        let json = #"""
        {
            "cult": [{"name": "Cult", "source": "HB", "_copy": {"name": "Cult of Orcus", "source": "MPMM"}}],
            "boon": [{"name": "Boon", "source": "HB", "_copy": {"name": "Demonic Boon of Orcus", "source": "MTF"}}]
        }
        """#
        #expect(throws: UnresolvedCopiesError([
            .cult: ["Cult of Orcus|MPMM"],
            .boon: ["Demonic Boon of Orcus|MTF"],
        ])) {
            try JSONDecoder().decode(
                CultsAndBoons.self,
                from: Data(json.utf8),
                configuration: CultsAndBoons.emptyConfiguration(editions: [:]),
            )
        }
    }
}
