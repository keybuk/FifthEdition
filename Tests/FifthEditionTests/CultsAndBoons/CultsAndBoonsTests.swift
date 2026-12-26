//
//  CultsAndBoonsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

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
}
