//
//  ItemProperty+Rules+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemPropertyRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "abbreviation": "S",
                "source": "PHB",
                "page": 147,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "reprintedAs": [
                    "2H|XPHB"
                ],
                "template": "{{prop_name_lower}}",
                "name": "special",
                "entries": [
                    "It is special."
                ]
            }
            """,
            value: ItemProperty.Rules(
                name: "special",
                source: "PHB",
                page: 147,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                reprintedAs: ["2H|XPHB"],
                property: .special,
                template: "{{prop_name_lower}}",
                entries: ["It is special."],
            ),
        )
    }

    @Test
    func `Name comes from the text`() throws {
        try testCodable(
            json: """
            {
                "abbreviation": "Vst",
                "source": "EGW",
                "entries": [
                    {
                        "type": "entries",
                        "name": "Vestige of Divergence",
                        "entries": [
                            "It grows."
                        ]
                    }
                ]
            }
            """,
            value: ItemProperty.Rules(
                name: "Vestige of Divergence",
                source: "EGW",
                property: .vestige,
                entries: [.entries(.init(name: "Vestige of Divergence", entries: ["It grows."]))],
            ),
        )
    }

    @Test
    func `Plain text isn't a name`() throws {
        try testCodable(
            json: """
            {
                "abbreviation": "Integrated",
                "source": "HFN25",
                "entries": [
                    "It can't be removed."
                ]
            }
            """,
            value: ItemProperty.Rules(
                name: "Integrated",
                source: "HFN25",
                property: ItemProperty(rawValue: "Integrated"),
                entries: ["It can't be removed."],
            ),
        )
    }

    @Test
    func `Name comes from the property`() throws {
        try testCodable(
            json: """
            {
                "abbreviation": "F",
                "source": "PHB"
            }
            """,
            value: ItemProperty.Rules(name: "Finesse", source: "PHB", property: .finesse),
        )
    }

    @Test
    func `Rules with values of the item`() throws {
        try testCodable(
            json: """
            {
                "abbreviation": "S",
                "source": "HB",
                "name": "Extended Reach",
                "entriesTemplate": [
                    "This weapon adds {{item.reach}} feet to your reach."
                ]
            }
            """,
            value: ItemProperty.Rules(
                name: "Extended Reach",
                source: "HB",
                property: .special,
                entries: ["This weapon adds {{item.reach}} feet to your reach."],
            ),
        )
    }
}
