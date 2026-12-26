//
//  Boon+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Testing
@testable import FifthEdition

struct BoonCodableTests {
    @Test
    func `Boon with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Demonic Boon of Balor",
                "source": "MTF",
                "type": "Demonic",
                "entries": [
                    "The recipient explodes."
                ]
            }
            """,
            value: Boon(
                name: "Demonic Boon of Balor",
                source: "MTF",
                type: .demonic,
                entries: ["The recipient explodes."],
            ),
        )
    }

    @Test
    func `Boon with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Demonic Boon of Orcus",
                "source": "MTF",
                "page": 34,
                "otherSources": [
                    {
                        "source": "HB"
                    }
                ],
                "referenceSources": [
                    "HB"
                ],
                "reprintedAs": [
                    {
                        "tag": "boon",
                        "uid": "Cult of Orcus|MPMM"
                    }
                ],
                "type": "Demonic",
                "abilityEntry": "Up to a +4 bonus to Wisdom",
                "signatureSpells": {
                    "entry": "{@spell False life} (1st level)"
                },
                "entries": [
                    "Orcus grants undeath."
                ]
            }
            """,
            value: Boon(
                name: "Demonic Boon of Orcus",
                source: "MTF",
                page: 34,
                otherSources: [Citation("HB")],
                referenceSources: ["HB"],
                reprintedAs: [Reprint(name: "Cult of Orcus", source: "MPMM", entity: .boon)],
                type: .demonic,
                abilityScoreAdjustment: "Up to a +4 bonus to Wisdom",
                signatureSpells: "{@spell False life} (1st level)",
                entries: ["Orcus grants undeath."],
            ),
        )
    }

    @Test
    func `Boon with a type used by homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Boon of the Spider",
                "source": "HB",
                "type": "SpideySense",
                "entries": []
            }
            """,
            value: Boon(name: "Boon of the Spider", source: "HB", type: .init(rawValue: "SpideySense"), entries: []),
        )
    }
}
