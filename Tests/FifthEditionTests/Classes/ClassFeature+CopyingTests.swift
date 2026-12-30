//
//  ClassFeature+CopyingTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct ClassFeatureCopyingTests {
    static let rage = ClassFeature(
        name: "Rage",
        source: "XPHB",
        page: 51,
        characterClass: "Barbarian|XPHB",
        level: 1,
        cost: .init("Rage"),
        entries: ["You can imbue yourself with a primal power.", "You can enter it as a Bonus Action."],
        headingDepth: 1,
    )

    @Test
    func `Copy is for another class and changes its entries`() throws {
        let json = #"""
        {
            "name": "Fury",
            "source": "HB",
            "className": "Berserker",
            "classSource": "HB",
            "level": 2,
            "_copy": {
                "name": "Rage",
                "source": "XPHB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "level": 1,
                "_mod": {
                    "entries": {
                        "mode": "replaceArr",
                        "replace": {"index": 1},
                        "items": ["You can enter it at any time."]
                    }
                }
            }
        }
        """#
        #expect(try decodeCopy(json: json, of: Self.rage) == ClassFeature(
            name: "Fury",
            source: "HB",
            copyOf: "Rage|Barbarian|XPHB|1",
            characterClass: "Berserker|HB",
            level: 2,
            cost: .init("Rage"),
            entries: ["You can imbue yourself with a primal power.", "You can enter it at any time."],
            headingDepth: 1,
        ))
    }

    @Test
    func `Copy is encoded with its parent`() throws {
        try testCodable(
            json: """
            {
                "name": "Fury",
                "source": "HB",
                "className": "Berserker",
                "classSource": "HB",
                "level": 2,
                "entries": [],
                "_copyOf": "Rage|Barbarian|XPHB|1"
            }
            """,
            value: ClassFeature(
                name: "Fury",
                source: "HB",
                copyOf: "Rage|Barbarian|XPHB|1",
                characterClass: "Berserker|HB",
                level: 2,
            ),
        )
    }
}
