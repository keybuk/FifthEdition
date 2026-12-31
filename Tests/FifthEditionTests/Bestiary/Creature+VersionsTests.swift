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
        try JSONDecoder().decode(
            Bestiary.self,
            from: Data(json.utf8),
            configuration: Bestiary.emptyConfiguration(editions: [:]),
        )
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
        #expect(bestiary.creatures.map(\.name) == ["Shadow Mastiff", "Shadow Mastiff Alpha", "Shadow Demon"])
        let version = bestiary.creatures[1]
        #expect(version.versionOf == UID("Shadow Mastiff", source: "MPMM"))
        #expect(version.copyOf == nil)
        #expect(version.versions == [])
        #expect(version.abilities[.strength] == 16)
        #expect(version.abilities[.intelligence] == 6)
        #expect(version.page == 220)
        #expect(version.otherSources == ["MTF"])
        #expect(version.hasToken == false)
        #expect(version.hasFluff)
        #expect(!version.hasFluffImages)
    }

    @Test
    func `Version has the source of its creature unless it states one`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Colossus",
                "source": "HB",
                "_versions": [{"name": "Sentient Colossus", "int": 12}]
            }]
        }
        """)
        #expect(bestiary.creatures[0].versions == [UID("Sentient Colossus", source: "HB")])
        #expect(bestiary.creatures[1].source == "HB")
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
        #expect(bestiary.creatures[1].page == 220)
        #expect(bestiary.creatures[1].habitat == [])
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
        #expect(bestiary.creatures[1].trait.map(\.name) == ["Ethereal Awareness", "Terrifying Howl"])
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
        #expect(bestiary.creatures[0].miscTags == [.hasMeleeWeaponAttacks])
        #expect(bestiary.creatures[1].miscTags == [])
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
        #expect(bestiary.creatures[1].size.sizes == [.tiny])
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
        #expect(bestiary.creatures[0].versions == [UID("Draconic Spirit (Acid)", source: "XPHB"),
                                                   UID("Draconic Spirit (Cold)", source: "XPHB")])
        #expect(bestiary.creatures.map(\.name) == ["Draconic Spirit",
                                                   "Draconic Spirit (Acid)",
                                                   "Draconic Spirit (Cold)"])
        #expect(bestiary.creatures[1].trait.first?.entries == ["Resistance to Acid damage."])
        #expect(bestiary.creatures[2].trait.first?.entries == ["Resistance to Cold damage."])
    }

    @Test
    func `Variables stand for values as well as text`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Graveknight",
                "source": "PKB",
                "_versions": [{
                    "_abstract": {
                        "name": "Graveknight ({{damageType}})",
                        "source": "PKB",
                        "damageTags": ["{{tag}}", "S"],
                        "immune": ["{{damageType}}", "necrotic"]
                    },
                    "_implementations": [{"_variables": {"damageType": "cold", "tag": "C"}}]
                }]
            }]
        }
        """)
        #expect(bestiary.creatures[1].name == "Graveknight (cold)")
        #expect(bestiary.creatures[1].damageDealt == [.cold, .slashing])
        #expect(bestiary.creatures[1].damageImmunities == [.damage(.cold), .damage(.necrotic)])
    }

    @Test
    func `Implementation overrides keys of its abstract version`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Draconic Spirit",
                "source": "XPHB",
                "int": 8,
                "_versions": [{
                    "_abstract": {"name": "Draconic Spirit ({{resist}})", "source": "XPHB", "int": 10, "wis": 14},
                    "_implementations": [{"_variables": {"resist": "Acid"}, "int": 12}]
                }]
            }]
        }
        """)
        #expect(bestiary.creatures[1].abilities == [.intelligence: 12, .wisdom: 14])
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
        #expect(bestiary.creatures.map(\.name) == ["Shadow Mastiff", "Shadow Mastiff Alpha", "Gloom Hound"])
        #expect(bestiary.creatures[2].versions == [])
    }

    @Test
    func `Variant with a version makes a stat block of its named entries`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Arcanaloth",
                "source": "MM",
                "otherSources": [{"source": "MPMM"}],
                "hasToken": true,
                "hasFluffImages": true,
                "action": [{"name": "Claws", "entries": ["Slash."]}],
                "_versions": [{"name": "Arcanaloth (Elder)", "source": "MM", "variant": null}],
                "variant": [{
                    "type": "variant",
                    "name": "Yugoloth Summoning",
                    "entries": [
                        "Some yugoloths can summon other yugoloths.",
                        {"type": "entries", "name": "Summon Yugoloth (1/Day)", "entries": ["Summon."]},
                        {"type": "entries", "name": "Empty", "entries": []}
                    ],
                    "_version": {"name": "Arcanaloth (Summoner)", "source": "MPMM", "addHeadersAs": "action"}
                }]
            }]
        }
        """)
        #expect(bestiary.creatures.map(\.name) == ["Arcanaloth", "Arcanaloth (Elder)", "Arcanaloth (Summoner)"])
        #expect(bestiary.creatures[0].versions == [UID("Arcanaloth (Elder)", source: "MM"),
                                                   UID("Arcanaloth (Summoner)", source: "MPMM")])
        #expect(bestiary.creatures[0].variants.count == 1)
        #expect(bestiary.creatures[1].variants == [])

        let summoner = bestiary.creatures[2]
        #expect(summoner.source == "MPMM")
        #expect(summoner.versionOf == UID("Arcanaloth", source: "MM"))
        #expect(summoner.variants == [])
        #expect(summoner.otherSources == [])
        #expect(summoner.hasToken == false)
        #expect(summoner.hasFluffImages)
        #expect(summoner.action.map(\.name) == ["Claws", "Summon Yugoloth (1/Day)"])

        // The versions and stat blocks of variants aren't made a second time when these are encoded and decoded.
        #expect(try JSONDecoder().decode(
            Bestiary.self,
            from: JSONEncoder().encode(bestiary),
            configuration: Bestiary.emptyConfiguration(editions: [:]),
        ) == bestiary)
    }

    @Test
    func `Variant with a version makes a stat block of the whole variant`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [{
                "name": "Goblin",
                "source": "MM",
                "variant": [
                    {"type": "variant", "name": "Ambusher", "entries": ["Hides."], "_version": {"addAs": "trait"}},
                    {"type": "variant", "name": "Lore", "entries": ["Goblins are small."]}
                ]
            }]
        }
        """)
        #expect(bestiary.creatures.map(\.name) == ["Goblin", "Ambusher"])
        #expect(bestiary.creatures[1].source == "MM")
        #expect(bestiary.creatures[1].trait == [Creature.Trait("Ambusher", entries: ["Hides."])])
    }

    @Test
    func `Copy that adds a variant with a version makes its stat block`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Goblin", "source": "MM"},
                {
                    "name": "Goblin Boss",
                    "source": "MM",
                    "_copy": {
                        "name": "Goblin",
                        "source": "MM",
                        "_mod": {
                            "variant": {
                                "mode": "appendArr",
                                "items": {
                                    "type": "variant",
                                    "name": "Boss Bonus",
                                    "entries": ["Commands."],
                                    "_version": {"name": "Goblin Boss (Commander)", "addAs": "bonus"}
                                }
                            }
                        }
                    }
                }
            ]
        }
        """)
        #expect(bestiary.creatures.map(\.name) == ["Goblin", "Goblin Boss", "Goblin Boss (Commander)"])
        #expect(bestiary.creatures[2].bonus == [Creature.Action("Boss Bonus", entries: ["Commands."])])
    }
}
