//
//  SubclassFeature+CopyingTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassFeatureCopyingTests {
    static let draconicSorcery = SubclassFeature(
        name: "Draconic Sorcery",
        source: "XPHB",
        page: 149,
        subclass: "Draconic|Sorcerer|XPHB|XPHB",
        level: 3,
        entries: ["The magic of dragons.", "Draconic Resilience."],
        headingDepth: 1,
    )

    @Test
    func `Copy is for another subclass and changes its entries`() throws {
        let json = #"""
        {
            "name": "Draconic Sorcery",
            "source": "WoW",
            "className": "Evoker",
            "classSource": "WoW",
            "subclassShortName": "Draconic",
            "subclassSource": "WoW",
            "level": 3,
            "_copy": {
                "name": "Draconic Sorcery",
                "source": "XPHB",
                "className": "Sorcerer",
                "classSource": "XPHB",
                "subclassShortName": "Draconic",
                "subclassSource": "XPHB",
                "level": 3,
                "_mod": {
                    "entries": {
                        "mode": "replaceArr",
                        "replace": {"index": 1},
                        "items": ["Evoker Spells."]
                    }
                }
            }
        }
        """#
        #expect(try decodeCopy(json: json, of: Self.draconicSorcery) == SubclassFeature(
            name: "Draconic Sorcery",
            source: "WoW",
            copyOf: "Draconic Sorcery|Sorcerer|XPHB|Draconic|XPHB|3",
            subclass: "Draconic|Evoker|WoW|WoW",
            level: 3,
            entries: ["The magic of dragons.", "Evoker Spells."],
            headingDepth: 1,
        ))
    }

    @Test
    func `Copy is encoded with its parent`() throws {
        try testCodable(
            json: """
            {
                "name": "Draconic Sorcery",
                "source": "WoW",
                "className": "Evoker",
                "classSource": "WoW",
                "subclassShortName": "Draconic",
                "subclassSource": "WoW",
                "level": 3,
                "entries": [],
                "_copyOf": "Draconic Sorcery|Sorcerer|XPHB|Draconic|XPHB|3"
            }
            """,
            value: SubclassFeature(
                name: "Draconic Sorcery",
                source: "WoW",
                copyOf: "Draconic Sorcery|Sorcerer|XPHB|Draconic|XPHB|3",
                subclass: "Draconic|Evoker|WoW|WoW",
                level: 3,
            ),
        )
    }
}
