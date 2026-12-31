//
//  BaseItemsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BaseItemsCodableTests {
    @Test
    func `Items and rules`() throws {
        try testCodable(
            json: """
            {
                "baseitem": [
                    {
                        "name": "Dagger",
                        "source": "PHB"
                    }
                ],
                "itemProperty": [
                    {
                        "abbreviation": "F",
                        "source": "PHB"
                    }
                ],
                "itemType": [
                    {
                        "name": "Tool",
                        "abbreviation": "T",
                        "source": "PHB"
                    }
                ],
                "itemTypeAdditionalEntries": [
                    {
                        "name": "Tool",
                        "source": "XGE",
                        "appliesTo": "T",
                        "entries": [
                            "Use it."
                        ]
                    }
                ],
                "itemEntry": [
                    {
                        "name": "Ring",
                        "source": "DMG",
                        "entriesTemplate": [
                            "Wear it."
                        ]
                    }
                ],
                "itemMastery": [
                    {
                        "name": "Sap",
                        "source": "XPHB",
                        "entries": [
                            "Hit it."
                        ]
                    }
                ]
            }
            """,
            value: BaseItems(
                items: [Item(name: "Dagger", source: "PHB")],
                properties: [.init(name: "Finesse", source: "PHB", property: .finesse)],
                types: [.init(name: "Tool", source: "PHB", type: .tool)],
                typeAdditions: [.init(name: "Tool", source: "XGE", appliesTo: Sourced(.tool), entries: ["Use it."])],
                entries: [.init(name: "Ring", source: "DMG", entries: ["Wear it."])],
                masteries: [.init(name: "Sap", source: "XPHB", entries: ["Hit it."])],
            ),
        )
    }

    @Test
    func `Type shares the text of another`() throws {
        let json = #"""
        {
            "itemType": [
                {
                    "name": "Vehicle (Air)",
                    "abbreviation": "AIR",
                    "source": "XPHB",
                    "_copy": {"abbreviation": "SHP", "source": "XPHB"}
                },
                {
                    "name": "Vehicle (Water)",
                    "abbreviation": "SHP",
                    "source": "XPHB",
                    "entries": ["It goes."]
                }
            ]
        }
        """#
        let baseItems = try JSONDecoder().decode(BaseItems.self, from: Data(json.utf8), configuration: [:])

        #expect(baseItems.types.first?.name == "Vehicle (Air)")
        #expect(baseItems.types.first?.entries == ["It goes."])
    }

    @Test
    func `Type shares the text of an unknown one`() {
        let json = #"""
        {
            "itemType": [
                {
                    "name": "Vehicle (Air)",
                    "abbreviation": "AIR",
                    "source": "XPHB",
                    "_copy": {"abbreviation": "SHP", "source": "XPHB"}
                }
            ]
        }
        """#

        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(BaseItems.self, from: Data(json.utf8), configuration: [:])
        }
    }
}
