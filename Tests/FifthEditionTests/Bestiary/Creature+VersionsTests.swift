//
//  Creature+VersionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureVersionsTests {
    /// Decodes a bestiary.
    /// - Parameter json: Data of the bestiary.
    /// - Returns: The decoded bestiary.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> Bestiary {
        try JSONDecoder().decode(Bestiary.self, from: Data(json.utf8))
    }

    @Test
    func `Creature holds the identities of its versions`() throws {
        let creature = try JSONDecoder().decode(Creature.self, from: Data("""
        {
            "name": "Shadow Mastiff",
            "source": "MPMM",
            "_versions": [{"name": "Shadow Mastiff Alpha", "source": "MPMM", "int": 6}]
        }
        """.utf8))
        #expect(creature.versions == [UID("Shadow Mastiff Alpha", source: "MPMM")])
    }

    @Test
    func `Version follows its creature in the bestiary`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {
                    "name": "Shadow Mastiff",
                    "source": "MPMM",
                    "page": 220,
                    "str": 16,
                    "int": 5,
                    "otherSources": [{"source": "MPMM"}, {"source": "MTF"}],
                    "hasToken": true,
                    "hasFluff": true,
                    "_versions": [{"name": "Shadow Mastiff Alpha", "source": "MPMM", "int": 6}]
                },
                {"name": "Shadow Demon", "source": "MPMM"}
            ]
        }
        """)
        #expect(bestiary.creature.map(\.name) == ["Shadow Mastiff", "Shadow Mastiff Alpha", "Shadow Demon"])
        let version = bestiary.creature[1]
        #expect(version.versionOf == UID("Shadow Mastiff", source: "MPMM"))
        #expect(version.copyOf == nil)
        #expect(version.versions == [])
        #expect(version.abilities[.strength] == 16)
        #expect(version.abilities[.intelligence] == 6)
        #expect(version.page == 220)
        #expect(version.otherSources == ["MTF"])
        #expect(version.hasToken == false)
        #expect(version.hasFluff == false)
    }

    @Test
    func `Version takes only the keys it preserves`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Shadow Mastiff",
                "source": "MPMM",
                "page": 220,
                "environment": ["underdark"],
                "_versions": [{"name": "Shadow Mastiff Alpha", "source": "MPMM", "_preserve": {"page": true}}]
            }]
        }
        """)
        #expect(bestiary.creature[1].page == 220)
        #expect(bestiary.creature[1].habitat == [])
    }

    @Test
    func `Version makes its changes`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Shadow Mastiff",
                "source": "MPMM",
                "trait": [{"name": "Ethereal Awareness", "entries": ["It sees ethereal creatures."]}],
                "_versions": [{
                    "name": "Shadow Mastiff Alpha",
                    "source": "MPMM",
                    "_mod": {"trait": {"mode": "appendArr", "items": {"name": "Terrifying Howl", "entries": ["Howl."]}}}
                }]
            }]
        }
        """)
        #expect(bestiary.creature[1].trait.map(\.name) == ["Ethereal Awareness", "Terrifying Howl"])
    }

    @Test
    func `Version clears a tag set stated as null`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Shadow Mastiff",
                "source": "MPMM",
                "miscTags": ["MW"],
                "_versions": [{"name": "Shadow Mastiff Alpha", "source": "MPMM", "miscTags": null}]
            }]
        }
        """)
        #expect(bestiary.creature[0].miscTags == [.hasMeleeWeaponAttacks])
        #expect(bestiary.creature[1].miscTags == [])
    }

    @Test
    func `Version with a single size`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Troll",
                "source": "MM",
                "size": ["L"],
                "_versions": [{"name": "Troll (Loathsome Limb; Severed Arm)", "source": "MM", "size": "T"}]
            }]
        }
        """)
        #expect(bestiary.creature[1].size.sizes == [.tiny])
    }

    @Test
    func `Abstract version makes a version for each implementation`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Draconic Spirit",
                "source": "XPHB",
                "_versions": [{
                    "_abstract": {
                        "name": "Draconic Spirit ({{resist}})",
                        "source": "XPHB",
                        "_mod": {
                            "trait": {
                                "mode": "appendArr",
                                "items": {"name": "Shared Resistances", "entries": ["Resistance to {{resist}} damage."]}
                            }
                        }
                    },
                    "_implementations": [{"_variables": {"resist": "Acid"}}, {"_variables": {"resist": "Cold"}}]
                }]
            }]
        }
        """)
        #expect(bestiary.creature[0].versions == [UID("Draconic Spirit (Acid)", source: "XPHB"),
                                                  UID("Draconic Spirit (Cold)", source: "XPHB")])
        #expect(bestiary.creature.map(\.name) == ["Draconic Spirit",
                                                  "Draconic Spirit (Acid)",
                                                  "Draconic Spirit (Cold)"])
        #expect(bestiary.creature[1].trait.first?.entries == ["Resistance to Acid damage."])
        #expect(bestiary.creature[2].trait.first?.entries == ["Resistance to Cold damage."])
    }

    @Test
    func `Implementation with other keys throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monster": [{
                    "name": "Draconic Spirit",
                    "source": "XPHB",
                    "_versions": [{
                        "_abstract": {"name": "Draconic Spirit ({{resist}})", "source": "XPHB"},
                        "_implementations": [{"_variables": {"resist": "Acid"}, "int": 10}]
                    }]
                }]
            }
            """)
        }
    }

    @Test
    func `Version that applies templates throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monster": [{
                    "name": "Shadow Mastiff",
                    "source": "MPMM",
                    "_versions": [{
                        "name": "Shadow Mastiff Zombie",
                        "source": "MPMM",
                        "_templates": [{"name": "Zombie", "source": "HB"}]
                    }]
                }]
            }
            """)
        }
    }

    @Test
    func `Copy leaves out the versions of its parent`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {
                    "name": "Shadow Mastiff",
                    "source": "MPMM",
                    "_versions": [{"name": "Shadow Mastiff Alpha", "source": "MPMM"}]
                },
                {"name": "Gloom Hound", "source": "HB", "_copy": {"name": "Shadow Mastiff", "source": "MPMM"}}
            ]
        }
        """)
        #expect(bestiary.creature.map(\.name) == ["Shadow Mastiff", "Shadow Mastiff Alpha", "Gloom Hound"])
        #expect(bestiary.creature[2].versions == [])
    }
}
