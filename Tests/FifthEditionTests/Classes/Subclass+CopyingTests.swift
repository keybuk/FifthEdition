//
//  Subclass+CopyingTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassCopyingTests {
    static let berserker = Subclass(
        name: "Path of the Berserker",
        shortName: "Berserker",
        source: "PHB",
        page: 49,
        srd: .present,
        edition: .legacy,
        characterClass: "Barbarian|PHB",
        spellcasting: .init(progression: .third),
        features: ["Path of the Berserker|Barbarian||Berserker||3"],
    )

    @Test
    func `Copy is for another class`() throws {
        let json = #"""
        {
            "name": "Path of the Berserker",
            "shortName": "Berserker",
            "source": "PHB",
            "className": "Barbarian",
            "classSource": "XPHB",
            "_copy": {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "PHB",
                "className": "Barbarian",
                "classSource": "PHB",
                "_preserve": {"page": true}
            }
        }
        """#
        #expect(try decodeCopy(json: json, of: Self.berserker) == Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "PHB",
            page: 49,
            edition: .legacy,
            copyOf: "Berserker|Barbarian",
            characterClass: "Barbarian|XPHB",
            spellcasting: .init(progression: .third),
            features: ["Path of the Berserker|Barbarian||Berserker||3"],
        ))
    }

    @Test
    func `Copy is encoded with its parent`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "PHB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "_copyOf": "Berserker|Barbarian"
            }
            """,
            value: Subclass(
                name: "Path of the Berserker",
                shortName: "Berserker",
                source: "PHB",
                copyOf: "Berserker|Barbarian",
                characterClass: "Barbarian|XPHB",
            ),
        )
    }
}
