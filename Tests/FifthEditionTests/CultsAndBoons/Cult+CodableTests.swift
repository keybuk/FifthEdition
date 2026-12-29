//
//  Cult+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Testing
@testable import FifthEdition

struct CultCodableTests {
    @Test
    func `Cult with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Cult of the Eternal Flame",
                "source": "PotA",
                "entries": [
                    "Everything burns."
                ]
            }
            """,
            value: Cult(name: "Cult of the Eternal Flame", source: "PotA", entries: ["Everything burns."]),
        )
    }

    @Test
    func `Cult that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Cult of the Ram",
                "source": "HB",
                "entries": [
                    "Horns are worn."
                ],
                "_copyOf": {
                    "name": "Cult of Orcus",
                    "source": "MPMM"
                }
            }
            """,
            value: Cult(
                name: "Cult of the Ram",
                source: "HB",
                copyOf: "Cult of Orcus|MPMM",
                entries: ["Horns are worn."],
            ),
        )
    }

    @Test
    func `Cult with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Cult of Levistus",
                "source": "MTF",
                "page": 20,
                "otherSources": [
                    {
                        "source": "MPMM",
                        "page": 226
                    }
                ],
                "referenceSources": [
                    "HB"
                ],
                "reprintedAs": [
                    "Cult of Levistus|MPMM"
                ],
                "legacy": true,
                "type": "Diabolical",
                "goal": {
                    "entry": "Survival and revenge"
                },
                "cultists": {
                    "entry": "{@creature Assassin}, {@creature spy}"
                },
                "signatureSpells": {
                    "entry": "{@spell Blade ward} (cantrip)"
                },
                "entries": [
                    "Levistus is stuck in the ice."
                ]
            }
            """,
            value: Cult(
                name: "Cult of Levistus",
                source: "MTF",
                page: 20,
                isLegacy: true,
                otherSources: [Citation("MPMM", page: 226)],
                referenceSources: ["HB"],
                reprintedAs: ["Cult of Levistus|MPMM"],
                type: .diabolical,
                goal: "Survival and revenge",
                cultists: "{@creature Assassin}, {@creature spy}",
                signatureSpells: "{@spell Blade ward} (cantrip)",
                entries: ["Levistus is stuck in the ice."],
            ),
        )
    }

    @Test
    func `Cult with a type used by homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Cult of the Spider",
                "source": "HB",
                "type": "SpideySense",
                "entries": []
            }
            """,
            value: Cult(name: "Cult of the Spider", source: "HB", type: .init(rawValue: "SpideySense"), entries: []),
        )
    }
}
