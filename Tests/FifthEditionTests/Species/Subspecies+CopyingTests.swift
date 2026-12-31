//
//  Subspecies+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubspeciesCopyingTests {
    @Test
    func `Copy takes the species of its parent`() throws {
        let json = #"""
        {
            "subrace": [
                {
                    "source": "PHB",
                    "raceName": "Human",
                    "raceSource": "PHB"
                },
                {
                    "name": "Variant",
                    "source": "PHB",
                    "raceName": "Human",
                    "raceSource": "PHB",
                    "entries": [
                        {
                            "type": "entries",
                            "name": "Feat",
                            "entries": ["You gain a feat."],
                            "data": {"overwrite": "Age"}
                        }
                    ]
                },
                {
                    "name": "Amonkhet",
                    "source": "PSA",
                    "_copy": {
                        "name": "Variant",
                        "source": "PHB",
                        "raceName": "Human",
                        "raceSource": "PHB"
                    }
                }
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        )
        #expect(taxonomy.subspecies.last == Subspecies(
            name: "Amonkhet",
            species: "Human|PHB",
            source: "PSA",
            copyOf: "Variant|Human|PHB|PHB",
            entries: [.entries(.init(name: "Feat", entries: ["You gain a feat."]))],
            replacedTraits: ["Feat": "Age"],
        ))
    }

    @Test
    func `Copy without a name is named for the species of its parent`() throws {
        let json = #"""
        {
            "subrace": [
                {
                    "name": "Variant",
                    "source": "PHB",
                    "raceName": "Human",
                    "raceSource": "PHB",
                    "speed": 30
                },
                {
                    "source": "PSA",
                    "_copy": {
                        "name": "Variant",
                        "source": "PHB",
                        "raceName": "Human",
                        "raceSource": "PHB"
                    }
                }
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        )
        #expect(taxonomy.subspecies.last == Subspecies(
            name: "Human",
            species: "Human|PHB",
            source: "PSA",
            copyOf: "Variant|Human|PHB|PHB",
            speeds: 30,
        ))
    }

    @Test
    func `Copy has the parent of its species when subspecies share a name`() throws {
        let json = #"""
        {
            "subrace": [
                {
                    "name": "Mark of Finding",
                    "source": "ERLW",
                    "raceName": "Half-Orc",
                    "raceSource": "PHB",
                    "speed": 30
                },
                {
                    "name": "Mark of Finding",
                    "source": "ERLW",
                    "raceName": "Human",
                    "raceSource": "PHB",
                    "speed": 35
                },
                {
                    "name": "Mark of Seeking",
                    "source": "HB",
                    "_copy": {
                        "name": "Mark of Finding",
                        "source": "ERLW",
                        "raceName": "Half-Orc",
                        "raceSource": "PHB"
                    }
                }
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        )
        #expect(taxonomy.subspecies.last == Subspecies(
            name: "Mark of Seeking",
            species: "Half-Orc|PHB",
            source: "HB",
            copyOf: "Mark of Finding|Half-Orc|PHB|ERLW",
            speeds: 30,
        ))
    }
}

struct SubspeciesVersionsTests {
    /// Subspecies whose version changes a trait of its species.
    static let subspeciesJson = #"""
    {
        "name": "Ravenite",
        "source": "EGW",
        "raceName": "Dragonborn",
        "raceSource": "PHB",
        "entries": [{"type": "entries", "name": "Vengeful Assault", "entries": ["You strike back."]}],
        "_versions": [{
            "_abstract": {
                "name": "Dragonborn (Ravenite; {{color}})",
                "source": "EGW",
                "_mod": {
                    "entries": {
                        "mode": "replaceArr",
                        "replace": "Breath Weapon",
                        "items": {
                            "type": "entries",
                            "name": "Breath Weapon",
                            "entries": ["You breathe {{damageType}}."]
                        }
                    }
                }
            },
            "_implementations": [{"_variables": {"color": "Black", "damageType": "acid"}, "resist": ["acid"]}]
        }]
    }
    """#

    static let species = Species(
        name: "Dragonborn",
        source: "PHB",
        speeds: 30,
        entries: [.entries(.init(name: "Breath Weapon", entries: ["You breathe something."]))],
    )

    static let version = Species(
        name: "Dragonborn (Ravenite; Black)",
        source: "EGW",
        versionOf: "Ravenite|EGW",
        subspecies: "Ravenite|Dragonborn|PHB|EGW",
        speeds: 30,
        entries: [
            .entries(.init(name: "Breath Weapon", entries: ["You breathe acid."])),
            .entries(.init(name: "Vengeful Assault", entries: ["You strike back."])),
        ],
        damageResistances: [.damage(.acid)],
    )

    @Test
    func `Version of a subspecies is a species`() throws {
        let json = """
        {
            "race": [{
                "name": "Dragonborn",
                "source": "PHB",
                "speed": 30,
                "entries": [{"type": "entries", "name": "Breath Weapon", "entries": ["You breathe something."]}]
            }],
            "subrace": [\(Self.subspeciesJson)]
        }
        """
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        )
        #expect(taxonomy.species == [Self.species, Self.version])
        #expect(taxonomy.subspecies.map(\.versions) == [[Self.version.uid]])
    }

    @Test
    func `Version of a subspecies needs the species`() throws {
        let data = Data(#"{"subrace": [\#(Self.subspeciesJson)]}"#.utf8)
        #expect(throws: UnresolvedCopiesError([.species: [Self.species.uid]])) {
            try JSONDecoder().decode(
                Taxonomy.self,
                from: data,
                configuration: Taxonomy.DecodingConfiguration(editions: [:]),
            )
        }

        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: data,
            configuration: Taxonomy.DecodingConfiguration(
                species: CopyDecodingConfiguration([Self.species.uid: Self.species], editions: [:]),
                subspecies: CopyDecodingConfiguration(editions: [:]),
            ),
        )
        #expect(taxonomy.species == [Self.version])

        // The version has been made, so doesn't need the species again when these are encoded and decoded.
        #expect(try JSONDecoder().decode(
            Taxonomy.self,
            from: JSONEncoder().encode(taxonomy),
            configuration: Taxonomy.DecodingConfiguration(editions: [:]),
        ) == taxonomy)
    }

    @Test
    func `Missing parents of species and subspecies are listed together`() {
        let json = """
        {
            "race": [{"name": "Wyrmborn", "source": "HB", "_copy": {"name": "Kobold", "source": "VGM"}}],
            "subrace": [
                \(Self.subspeciesJson),
                {
                    "name": "Lofty",
                    "source": "HB",
                    "_copy": {"name": "High", "source": "PHB", "raceName": "Elf", "raceSource": "PHB"}
                }
            ]
        }
        """
        #expect(throws: UnresolvedCopiesError([
            .species: ["Kobold|VGM", Self.species.uid],
            .subspecies: ["High|PHB"],
        ])) {
            try JSONDecoder().decode(
                Taxonomy.self,
                from: Data(json.utf8),
                configuration: Taxonomy.DecodingConfiguration(editions: [:]),
            )
        }
    }
}
