//
//  LegendaryGroup+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct LegendaryGroupCodableTests {
    @Test
    func `Legendary group with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Lich",
                "source": "MM"
            }
            """,
            value: LegendaryGroup("Lich", source: "MM"),
        )
    }

    @Test
    func `Legendary group that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Duke",
                "source": "HB",
                "_copyOf": {
                    "name": "Archdevil",
                    "source": "CoA"
                }
            }
            """,
            value: LegendaryGroup("Duke", source: "HB", copyOf: "Archdevil|CoA"),
        )
    }

    @Test
    func `Legendary group with versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Lich",
                "source": "MM",
                "_versionUIDs": [
                    {
                        "name": "Lich (Elder)",
                        "source": "MM"
                    },
                    {
                        "name": "Lich (Shadow)",
                        "source": "MM"
                    }
                ]
            }
            """,
            value: LegendaryGroup(
                "Lich",
                source: "MM",
                versions: ["Lich (Elder)|MM", "Lich (Shadow)|MM"],
            ),
        )
    }

    @Test
    func `Legendary group that is a version`() throws {
        try testCodable(
            json: """
            {
                "name": "Lich (Elder)",
                "source": "MM",
                "_versionOf": {
                    "name": "Lich",
                    "source": "MM"
                }
            }
            """,
            value: LegendaryGroup(
                "Lich (Elder)",
                source: "MM",
                versionOf: "Lich|MM",
            ),
        )
    }

    @Test
    func `Legendary group with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Arasta",
                "source": "MOT",
                "page": 249,
                "additionalSources": [
                    {
                        "source": "HB",
                        "page": 1
                    }
                ],
                "lairActions": [
                    "Webs fill the lair."
                ],
                "regionalEffects": [
                    "Spiders gather."
                ],
                "mythicEncounter": [
                    "Arasta calls on her armor."
                ]
            }
            """,
            value: LegendaryGroup(
                "Arasta",
                source: "MOT",
                page: 249,
                additionalSources: [Citation("HB", page: 1)],
                lairActions: ["Webs fill the lair."],
                regionalEffects: ["Spiders gather."],
                mythicEncounter: ["Arasta calls on her armor."],
            ),
        )
    }
}
