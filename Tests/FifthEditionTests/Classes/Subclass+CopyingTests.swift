//
//  Subclass+CopyingTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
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
    func `Copy changes the list of features and adds columns`() throws {
        let json = #"""
        {
            "name": "Path of the Berserker",
            "shortName": "Berserker",
            "source": "HB",
            "className": "Barbarian",
            "classSource": "XPHB",
            "_copy": {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "PHB",
                "className": "Barbarian",
                "classSource": "PHB",
                "_mod": {
                    "subclassFeatures": {"mode": "appendArr", "items": ["Frenzy|Barbarian||Berserker||3"]},
                    "subclassTableGroups": {
                        "mode": "appendArr",
                        "items": {"colLabels": ["Frenzy Damage"], "rows": [[2]]}
                    }
                }
            }
        }
        """#
        let copy = try decodeCopy(json: json, of: Self.berserker)
        #expect(copy.features == Self.berserker.features + ["Frenzy|Barbarian||Berserker||3"])
        #expect(copy.tableGroups == [
            ClassTableGroup(columns: ["Frenzy Damage"], rows: .entries([[.integer(2)]])),
        ])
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

struct SubclassVersionsTests {
    /// Decodes a subclass and its versions.
    /// - Parameter versions: JSON of the versions, separated by commas.
    /// - Returns: The subclass, followed by its versions.
    /// - Throws: Any error from decoding.
    static func decode(versions: String) throws -> [Subclass] {
        let json = #"""
        {
            "subclass": [{
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "PHB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "page": 49,
                "subclassFeatures": ["Path of the Berserker|Barbarian||Berserker||3"],
                "_versions": [\#(versions)]
            }]
        }
        """#
        return try JSONDecoder().decode(
            Classes.self,
            from: Data(json.utf8),
            configuration: Classes.emptyConfiguration(editions: [:]),
        ).subclasses
    }

    @Test
    func `Version follows its subclass and takes what it leaves out`() throws {
        let subclasses = try Self.decode(versions: #"{"name": "Path of the Berserker; Unarmed", "source": "HB"}"#)
        #expect(subclasses.map(\.name) == ["Path of the Berserker", "Path of the Berserker; Unarmed"])
        #expect(subclasses[0].versions == [subclasses[1].identifier])
        #expect(subclasses[1] == Subclass(
            name: "Path of the Berserker; Unarmed",
            shortName: "Path of the Berserker; Unarmed",
            source: "HB",
            page: 49,
            versionOf: "Berserker|Barbarian|XPHB",
            characterClass: "Barbarian|XPHB",
            features: ["Path of the Berserker|Barbarian||Berserker||3"],
        ))
    }

    @Test
    func `Version takes only the printed properties it preserves`() throws {
        let subclasses = try Self.decode(versions: #"{"name": "Unarmed", "source": "HB", "_preserve": {"srd": true}}"#)
        #expect(subclasses[1].page == nil)
        #expect(subclasses[1].features == subclasses[0].features)
    }

    @Test
    func `Version states its short name and class`() throws {
        let subclasses = try Self.decode(versions: #"""
        {
            "name": "Path of the Brawler",
            "shortName": "Brawler",
            "source": "PHB",
            "className": "Fighter",
            "classSource": "PHB"
        }
        """#)
        #expect(subclasses[0].versions == ["Brawler|Fighter"])
        #expect(subclasses[1].identifier == "Brawler|Fighter")
    }

    @Test
    func `Subclass is encoded with its versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "PHB",
                "className": "Barbarian",
                "classSource": "PHB",
                "_versionIdentifiers": [
                    "Brawler|Barbarian||HB"
                ]
            }
            """,
            value: Subclass(
                name: "Path of the Berserker",
                shortName: "Berserker",
                source: "PHB",
                versions: ["Brawler|Barbarian||HB"],
                characterClass: "Barbarian|PHB",
            ),
        )
    }

    @Test
    func `Version is encoded with its subclass`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Brawler",
                "shortName": "Brawler",
                "source": "HB",
                "className": "Barbarian",
                "classSource": "PHB",
                "_versionOf": "Berserker|Barbarian"
            }
            """,
            value: Subclass(
                name: "Path of the Brawler",
                shortName: "Brawler",
                source: "HB",
                versionOf: "Berserker|Barbarian",
                characterClass: "Barbarian|PHB",
            ),
        )
    }
}
