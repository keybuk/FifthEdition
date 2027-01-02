//
//  Homebrew+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/5/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct HomebrewCodableTests {
    @Test
    func `Homebrew with required fields`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                }
            }
            """,
            value: Homebrew(meta: .init(sources: [
                    .init(source: "SandsOfDoom",
                          abbreviation: "SoD'24",
                          name: "Sands of Doom",
                          version: "1.0"),
                ],
                added: Date(timeIntervalSince1970: 1_763_070_112),
                lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                edition: .one)),
        )
    }

    @Test
    func `Homebrew with adventure`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "adventure": [
                    {
                        "name": "Sands of Doom",
                        "id": "SandsOfDoom",
                        "source": "SandsOfDoom",
                        "group": "supplement",
                        "published": "2022-05-02",
                        "storyline": "Sands of Doom",
                        "contents": [],
                        "level": {
                            "start": 1,
                            "end": 11
                        }
                    }
                ]
            }
            """,
            value: Homebrew(meta: .init(sources: [
                                .init(source: "SandsOfDoom",
                                      abbreviation: "SoD'24",
                                      name: "Sands of Doom",
                                      version: "1.0"),
                            ],
                            added: Date(timeIntervalSince1970: 1_763_070_112),
                            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                            edition: .one),
                            adventures: [
                                Adventure(name: "Sands of Doom",
                                          id: "SandsOfDoom",
                                          source: "SandsOfDoom",
                                          group: .supplement,
                                          published: #require(DateComponents(
                                              calendar: Calendar(identifier: .iso8601),
                                              year: 2022,
                                              month: 5,
                                              day: 2,
                                          ).date),
                                          level: .range(1...11),
                                          storyline: .init(rawValue: "Sands of Doom"),
                                          contents: []),
                            ]),
        )
    }

    @Test
    func `Homebrew with the text of an adventure and a book`() throws {
        let published = try #require(DateComponents(
            calendar: Calendar(identifier: .iso8601),
            year: 2022,
            month: 5,
            day: 2,
        ).date)
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "adventure": [
                    {
                        "name": "Sands of Doom",
                        "id": "SandsOfDoom",
                        "source": "SandsOfDoom",
                        "group": "supplement",
                        "published": "2022-05-02",
                        "storyline": "Sands of Doom",
                        "contents": [{"name": "Introduction"}],
                        "level": {
                            "start": 1,
                            "end": 11
                        }
                    }
                ],
                "adventureData": [
                    {
                        "id": "SandsOfDoom",
                        "source": "SandsOfDoom",
                        "data": [{"type": "section", "name": "Introduction", "entries": ["Sand."]}]
                    }
                ],
                "book": [
                    {
                        "name": "Player's Guide",
                        "id": "SandsOfDoomPG",
                        "source": "SandsOfDoom",
                        "group": "homebrew",
                        "published": "2022-05-02",
                        "contents": [{"name": "Characters"}]
                    }
                ],
                "bookData": [
                    {
                        "id": "SandsOfDoomPG",
                        "source": "SandsOfDoom",
                        "data": [{"type": "section", "name": "Characters", "entries": ["More sand."]}]
                    }
                ]
            }
            """,
            value: Homebrew(meta: .init(sources: [
                                .init(source: "SandsOfDoom",
                                      abbreviation: "SoD'24",
                                      name: "Sands of Doom",
                                      version: "1.0"),
                            ],
                            added: Date(timeIntervalSince1970: 1_763_070_112),
                            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                            edition: .one),
                            adventures: [
                                Adventure(name: "Sands of Doom",
                                          id: "SandsOfDoom",
                                          source: "SandsOfDoom",
                                          group: .supplement,
                                          published: published,
                                          level: .range(1...11),
                                          storyline: .init(rawValue: "Sands of Doom"),
                                          contents: [Contents("Introduction")],
                                          entries: [.section(.init(name: "Introduction", entries: ["Sand."]))]),
                            ],
                            books: [
                                Book(name: "Player's Guide",
                                     id: "SandsOfDoomPG",
                                     source: "SandsOfDoom",
                                     group: .homebrew,
                                     published: published,
                                     contents: [Contents("Characters")],
                                     entries: [.section(.init(name: "Characters", entries: ["More sand."]))]),
                            ]),
        )
    }

    @Test
    func `Homebrew with creature`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "monster": [
                    {
                        "name": "Anubian Footman",
                        "size": [
                            "M"
                        ],
                        "type": "humanoid",
                        "source": "SandsOfDoom",
                        "_edition": "one"
                    }
                ]
            }
            """,
            value: Homebrew(meta: .init(sources: [
                                .init(source: "SandsOfDoom",
                                      abbreviation: "SoD'24",
                                      name: "Sands of Doom",
                                      version: "1.0"),
                            ],
                            added: Date(timeIntervalSince1970: 1_763_070_112),
                            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                            edition: .one),
                            creatures: [
                                Creature(name: "Anubian Footman",
                                         source: "SandsOfDoom",
                                         edition: .modern,
                                         size: [.medium],
                                         type: [.humanoid]),
                            ]),
        )
    }

    @Test
    func `Homebrew with legendary group`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "legendaryGroup": [
                    {
                        "name": "Sand Lich",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "lairActions": [
                            "The dunes shift."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                legendaryGroups: [
                    LegendaryGroup(
                        "Sand Lich",
                        source: "SandsOfDoom",
                        edition: .modern,
                        lairActions: ["The dunes shift."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Version of another source takes the edition of the homebrew`() throws {
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: Data("""
        {
            "_meta": {
                "sources": [
                    {
                        "json": "GreatDale",
                        "abbreviation": "GD",
                        "full": "The Great Dale",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "classic"
            },
            "monster": [
                {
                    "name": "Vosthor",
                    "source": "GreatDale",
                    "_versions": [{"name": "Vosthor (Archer)", "source": "MTF"}]
                }
            ]
        }
        """.utf8), configuration: Homebrew.emptyConfiguration())
        #expect(homebrew.creatures.map(\.source) == ["GreatDale", "MTF"])
        #expect(homebrew.creatures.map(\._edition) == [.legacy, .legacy])
    }

    @Test
    func `Edition of another source in the configuration is used`() throws {
        var configuration = Homebrew.DecodingConfiguration()
        configuration.creatures.creatures.editions["XMM"] = .modern
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: Data("""
        {
            "_meta": {
                "sources": [
                    {
                        "json": "GreatDale",
                        "abbreviation": "GD",
                        "full": "The Great Dale",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "classic"
            },
            "monster": [
                {"name": "Vosthor", "source": "GreatDale"},
                {"name": "Goblin Warrior", "source": "XMM"}
            ]
        }
        """.utf8), configuration: configuration)
        #expect(homebrew.creatures.map(\._edition) == [.legacy, .modern])
    }

    @Test
    func `Homebrew with book`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "FleeMortals",
                            "abbreviation": "FM!",
                            "full": "Flee, Mortals!",
                            "version": "1.1"
                        }
                    ],
                    "dateAdded": 1692310105,
                    "dateLastModified": 1772404109,
                    "edition": "classic"
                },
                "book": [
                    {
                        "name": "Flee, Mortals!",
                        "id": "FleeMortals",
                        "source": "FleeMortals",
                        "group": "supplement-alt",
                        "published": "2022-04-02",
                        "contents": []
                    }
                ]
            }
            """,
            value: Homebrew(meta: .init(sources: [
                                .init(source: "FleeMortals",
                                      abbreviation: "FM!",
                                      name: "Flee, Mortals!",
                                      version: "1.1"),
                            ],
                            added: Date(timeIntervalSince1970: 1_692_310_105),
                            lastModified: Date(timeIntervalSince1970: 1_772_404_109),
                            edition: .legacy),
                            books: [
                                Book(name: "Flee, Mortals!",
                                     id: "FleeMortals",
                                     source: "FleeMortals",
                                     group: .supplementAlt,
                                     published: #require(DateComponents(
                                         calendar: Calendar(identifier: .iso8601),
                                         year: 2022,
                                         month: 4,
                                         day: 2,
                                     ).date),
                                     contents: []),
                            ]),
        )
    }

    @Test
    func `Homebrew with spell`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "spell": [
                    {
                        "name": "Dust Devil",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "level": 2,
                        "school": "V",
                        "time": [
                            {
                                "number": 1,
                                "unit": "action"
                            }
                        ],
                        "range": {
                            "type": "point",
                            "distance": {
                                "type": "feet",
                                "amount": 60
                            }
                        },
                        "duration": [
                            {
                                "type": "instant"
                            }
                        ],
                        "entries": [
                            "Sand whirls around the target."
                        ],
                        "classes": {
                            "fromClassList": [
                                {
                                    "name": "Druid",
                                    "source": "XPHB"
                                }
                            ]
                        }
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                spells: [
                    Spell(
                        name: "Dust Devil",
                        source: "SandsOfDoom",
                        edition: .modern,
                        level: 2,
                        school: .evocation,
                        castingTime: [ActivationTime(.action, number: 1)],
                        range: EffectRange(.point, distance: .feet(60)),
                        duration: [EffectDuration(.instant)],
                        entries: ["Sand whirls around the target."],
                    ),
                ],
                spellSources: ["Dust Devil|SandsOfDoom": .init(classes: [.init(name: "Druid", source: "XPHB")])],
            ),
        )
    }

    @Test
    func `Classes of a spell that isn't in the homebrew can't be encoded`() {
        let homebrew = Homebrew(
            meta: .init(sources: [], added: .distantPast, lastModified: .distantPast, edition: .one),
            spellSources: ["Dust Devil|SandsOfDoom": .init(classes: [.init(name: "Druid", source: "XPHB")])],
        )
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(homebrew)
        }
    }

    @Test
    func `Homebrew with rules for actions, conditions, diseases, and statuses`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "action": [
                    {
                        "name": "Bury",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "You cover a creature or an object with sand."
                        ]
                    }
                ],
                "condition": [
                    {
                        "name": "Parched",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "A parched creature gains no benefit from a rest."
                        ]
                    }
                ],
                "disease": [
                    {
                        "name": "Sand Lung",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "Grit fills the lungs of the infected creature."
                        ]
                    }
                ],
                "status": [
                    {
                        "name": "Half-Buried",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "A half-buried creature can't move."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                actions: [
                    Action.Rules(
                        name: "Bury",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["You cover a creature or an object with sand."],
                    ),
                ],
                conditions: [
                    Condition.Rules(
                        name: "Parched",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["A parched creature gains no benefit from a rest."],
                    ),
                ],
                diseases: [
                    Disease.Rules(
                        name: "Sand Lung",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["Grit fills the lungs of the infected creature."],
                    ),
                ],
                statuses: [
                    Status.Rules(
                        name: "Half-Buried",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["A half-buried creature can't move."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with items, groups of them, and mundane ones`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "item": [
                    {
                        "name": "Sand in a Bottle",
                        "source": "SandsOfDoom",
                        "edition": "one"
                    }
                ],
                "itemGroup": [
                    {
                        "name": "Bottled Things",
                        "source": "SandsOfDoom",
                        "edition": "one"
                    }
                ],
                "baseitem": [
                    {
                        "name": "Bottle Knife",
                        "source": "SandsOfDoom",
                        "edition": "one"
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                items: [Item(name: "Sand in a Bottle", source: "SandsOfDoom", edition: .modern)],
                itemGroups: [Item(name: "Bottled Things", source: "SandsOfDoom", edition: .modern)],
                baseItems: [Item(name: "Bottle Knife", source: "SandsOfDoom", edition: .modern)],
            ),
        )
    }

    @Test
    func `Homebrew with rules and text for items`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "itemProperty": [
                    {
                        "abbreviation": "Gritty",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "It gets everywhere."
                        ]
                    }
                ],
                "itemType": [
                    {
                        "name": "Sand",
                        "abbreviation": "Sandy",
                        "source": "SandsOfDoom",
                        "_edition": "one"
                    }
                ],
                "itemEntry": [
                    {
                        "name": "Grain",
                        "source": "SandsOfDoom",
                        "entriesTemplate": [
                            "It is small."
                        ]
                    }
                ],
                "itemTypeAdditionalEntries": [
                    {
                        "name": "Tool",
                        "source": "SandsOfDoom",
                        "appliesTo": "T",
                        "entries": [
                            "Shake it out first."
                        ]
                    }
                ],
                "itemMastery": [
                    {
                        "name": "Scour",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "It stings."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                itemProperties: [
                    .init(
                        name: "Gritty",
                        source: "SandsOfDoom",
                        edition: .modern,
                        property: ItemProperty(rawValue: "Gritty"),
                        entries: ["It gets everywhere."],
                    ),
                ],
                itemTypes: [
                    .init(name: "Sand", source: "SandsOfDoom", edition: .modern, type: ItemType(rawValue: "Sandy")),
                ],
                itemEntries: [ItemEntry(name: "Grain", source: "SandsOfDoom", entries: ["It is small."])],
                itemTypeAdditions: [
                    .init(
                        name: "Tool",
                        source: "SandsOfDoom",
                        appliesTo: Sourced(.tool),
                        entries: ["Shake it out first."],
                    ),
                ],
                itemMasteries: [
                    .init(name: "Scour", source: "SandsOfDoom", edition: .modern, entries: ["It stings."]),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with magic variants, and the tables of treasure they are in`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "magicvariant": [
                    {
                        "name": "Sandy Shield",
                        "edition": "one",
                        "requires": [
                            {
                                "type": "S"
                            }
                        ],
                        "inherits": {
                            "source": "SandsOfDoom",
                            "rarity": "uncommon"
                        }
                    }
                ],
                "linkedLootTables": {
                    "SandsOfDoom": {
                        "Sandy Shield": [
                            "Magic Item Table F"
                        ]
                    }
                }
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                magicVariants: [
                    MagicVariant(
                        requirements: [.init(type: Sourced(.shield))],
                        inherited: Item(
                            name: "Sandy Shield",
                            source: "SandsOfDoom",
                            edition: .modern,
                            rarity: .uncommon,
                        ),
                    ),
                ],
                linkedLootTables: ["Sandy Shield|SandsOfDoom": ["Magic Item Table F|DMG"]],
            ),
        )
    }

    @Test
    func `Homebrew with backgrounds and character options`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "background": [
                    {
                        "name": "Sand Sweeper",
                        "source": "SandsOfDoom",
                        "edition": "one",
                        "entries": [
                            "The work is never done."
                        ]
                    }
                ],
                "charoption": [
                    {
                        "name": "Sunstroke",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "optionType": [
                            "CS"
                        ],
                        "entries": [
                            "You saw a lake, and told everybody."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                backgrounds: [
                    Background(
                        name: "Sand Sweeper",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["The work is never done."],
                    ),
                ],
                characterOptions: [
                    CharacterOption(
                        name: "Sunstroke",
                        source: "SandsOfDoom",
                        edition: .modern,
                        types: [.characterSecret],
                        entries: ["You saw a lake, and told everybody."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with languages, tables, and rules`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "language": [
                    {
                        "name": "Dunespeech",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "script": "Draconic"
                    }
                ],
                "table": [
                    {
                        "name": "Desert Finds",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "rows": [
                            [
                                "A buried coin"
                            ]
                        ]
                    }
                ],
                "variantrule": [
                    {
                        "name": "Heatstroke",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "Travel by day costs a creature its strength."
                        ]
                    }
                ],
                "skill": [
                    {
                        "name": "Sandcraft",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "Your Wisdom (Sandcraft) check tells firm ground from quicksand."
                        ]
                    }
                ],
                "sense": [
                    {
                        "name": "Sandsight",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "A creature with sandsight sees through blowing sand."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                languages: [
                    Language.Rules(
                        name: "Dunespeech",
                        source: "SandsOfDoom",
                        edition: .modern,
                        script: Script("Draconic"),
                    ),
                ],
                tables: [
                    Table(
                        name: "Desert Finds",
                        source: "SandsOfDoom",
                        edition: .modern,
                        content: .table(Entry.Table(rows: [.cells(["A buried coin"])])),
                    ),
                ],
                rules: [
                    Rule(
                        name: "Heatstroke",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["Travel by day costs a creature its strength."],
                    ),
                ],
                skills: [
                    Skill.Rules(
                        name: "Sandcraft",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["Your Wisdom (Sandcraft) check tells firm ground from quicksand."],
                    ),
                ],
                senses: [
                    Sense.Rules(
                        name: "Sandsight",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["A creature with sandsight sees through blowing sand."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with objects, traps, and hazards`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "object": [
                    {
                        "name": "Sand Barrel",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "size": [
                            "M"
                        ],
                        "objectType": "U",
                        "hp": 18
                    }
                ],
                "trap": [
                    {
                        "name": "Sandfall",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "trapHazType": "MECH",
                        "entries": []
                    }
                ],
                "hazard": [
                    {
                        "name": "Sand",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": []
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                objects: [
                    Object(
                        name: "Sand Barrel",
                        source: "SandsOfDoom",
                        edition: .modern,
                        type: .unknown,
                        size: [.medium],
                        hitPoints: .fixed(18),
                    ),
                ],
                traps: [Trap(name: "Sandfall", source: "SandsOfDoom", edition: .modern, type: .mechanical)],
                hazards: [Hazard(name: "Sand", source: "SandsOfDoom", edition: .modern)],
            ),
        )
    }

    @Test
    func `Homebrew with vehicles and upgrades for them`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "vehicle": [
                    {
                        "vehicleType": "SHIP",
                        "name": "Sand Skiff",
                        "source": "SandsOfDoom",
                        "_edition": "one"
                    }
                ],
                "vehicleUpgrade": [
                    {
                        "name": "Sand Sails",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "upgradeType": [
                            "SHP:M"
                        ],
                        "entries": [
                            "Faster, and scratchier."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                vehicles: [.ship(.init(name: "Sand Skiff", source: "SandsOfDoom", edition: .modern))],
                vehicleUpgrades: [
                    VehicleUpgrade(
                        name: "Sand Sails",
                        source: "SandsOfDoom",
                        edition: .modern,
                        types: [.shipMovement],
                        entries: ["Faster, and scratchier."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with classes, subclasses, and their features`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "class": [
                    {
                        "name": "Digger",
                        "source": "SandsOfDoom",
                        "edition": "one",
                        "hd": {
                            "number": 1,
                            "faces": 8
                        },
                        "classFeatures": [
                            "Shovel|Digger|SandsOfDoom|1"
                        ]
                    }
                ],
                "subclass": [
                    {
                        "name": "Way of the Bucket",
                        "shortName": "Bucket",
                        "source": "SandsOfDoom",
                        "edition": "one",
                        "className": "Digger",
                        "classSource": "SandsOfDoom",
                        "subclassFeatures": [
                            "Pour|Digger|SandsOfDoom|Bucket|SandsOfDoom|3"
                        ]
                    }
                ],
                "classFeature": [
                    {
                        "name": "Shovel",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "className": "Digger",
                        "classSource": "SandsOfDoom",
                        "level": 1,
                        "entries": [
                            "You always have one."
                        ]
                    }
                ],
                "subclassFeature": [
                    {
                        "name": "Pour",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "className": "Digger",
                        "classSource": "SandsOfDoom",
                        "subclassShortName": "Bucket",
                        "subclassSource": "SandsOfDoom",
                        "level": 3,
                        "entries": [
                            "The sand has to go somewhere."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                classes: [
                    CharacterClass(
                        name: "Digger",
                        source: "SandsOfDoom",
                        edition: .modern,
                        hitDie: .d8,
                        features: ["Shovel|Digger|SandsOfDoom|1"],
                    ),
                ],
                subclasses: [
                    Subclass(
                        name: "Way of the Bucket",
                        shortName: "Bucket",
                        source: "SandsOfDoom",
                        edition: .modern,
                        characterClass: "Digger|SandsOfDoom",
                        features: ["Pour|Digger|SandsOfDoom|Bucket|SandsOfDoom|3"],
                    ),
                ],
                classFeatures: [
                    ClassFeature(
                        name: "Shovel",
                        source: "SandsOfDoom",
                        edition: .modern,
                        characterClass: "Digger|SandsOfDoom",
                        level: 1,
                        entries: ["You always have one."],
                    ),
                ],
                subclassFeatures: [
                    SubclassFeature(
                        name: "Pour",
                        source: "SandsOfDoom",
                        edition: .modern,
                        subclass: "Bucket|Digger|SandsOfDoom|SandsOfDoom",
                        level: 3,
                        entries: ["The sand has to go somewhere."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with cults, boons, and deities`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "cult": [
                    {
                        "name": "Cult of the Buried Sun",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "They keep digging."
                        ]
                    }
                ],
                "boon": [
                    {
                        "name": "Boon of the Dunes",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "type": "Demonic",
                        "entries": [
                            "Sand no longer gets everywhere."
                        ]
                    }
                ],
                "deity": [
                    {
                        "name": "Sahra",
                        "pantheon": "Desert",
                        "source": "SandsOfDoom",
                        "_edition": "one"
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                cults: [
                    Cult(
                        name: "Cult of the Buried Sun",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["They keep digging."],
                    ),
                ],
                boons: [
                    Boon(
                        name: "Boon of the Dunes",
                        source: "SandsOfDoom",
                        edition: .modern,
                        type: .demonic,
                        entries: ["Sand no longer gets everywhere."],
                    ),
                ],
                deities: [
                    Deity(
                        name: "Sahra",
                        source: "SandsOfDoom",
                        edition: .modern,
                        pantheon: Pantheon(rawValue: "Desert"),
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with encounter and name tables`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "encounter": [
                    {
                        "name": "Dunes",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "tables": [
                            {
                                "diceExpression": "1d6",
                                "table": [
                                    {
                                        "min": 1,
                                        "max": 6,
                                        "result": "A mirage"
                                    }
                                ]
                            }
                        ]
                    }
                ],
                "name": [
                    {
                        "name": "Nomad",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "tables": [
                            {
                                "option": "Clan",
                                "table": [
                                    {
                                        "min": 1,
                                        "max": 6,
                                        "result": "Dunewalker"
                                    }
                                ]
                            }
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                encounterTableGroups: [
                    EncounterTableGroup(
                        name: "Dunes",
                        source: "SandsOfDoom",
                        edition: .modern,
                        tables: [.init(dice: .dice(.d6), rows: [.init(rolls: 1...6, encounter: "A mirage")])],
                    ),
                ],
                nameTableGroups: [
                    NameTableGroup(
                        name: "Nomad",
                        source: "SandsOfDoom",
                        edition: .modern,
                        tables: [.init(option: "Clan", rows: [.init(rolls: 1...6, name: "Dunewalker")])],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with feats and optional features`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "feat": [
                    {
                        "name": "Sand Walker",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "entries": [
                            "You walk without rhythm."
                        ]
                    }
                ],
                "optionalfeature": [
                    {
                        "name": "Gritty Spell",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "featureType": [
                            "MM"
                        ],
                        "entries": [
                            "It crunches."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                feats: [
                    Feat(
                        name: "Sand Walker",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["You walk without rhythm."],
                    ),
                ],
                optionalFeatures: [
                    OptionalFeature(
                        name: "Gritty Spell",
                        source: "SandsOfDoom",
                        edition: .modern,
                        types: [.metamagic],
                        entries: ["It crunches."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with psionics and bastion facilities`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "psionic": [
                    {
                        "name": "Sandstep",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "type": "T"
                    }
                ],
                "facility": [
                    {
                        "name": "Sandpit",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "facilityType": "basic",
                        "entries": [
                            "Somewhere to sink."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                psionics: [
                    Psionic(name: "Sandstep", source: "SandsOfDoom", edition: .modern, type: .talent),
                ],
                facilities: [
                    BastionFacility(
                        name: "Sandpit",
                        source: "SandsOfDoom",
                        edition: .modern,
                        type: .basic,
                        entries: ["Somewhere to sink."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with species and subspecies`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "race": [
                    {
                        "name": "Sandfolk",
                        "source": "SandsOfDoom",
                        "edition": "one",
                        "entries": [
                            "You have been here all along."
                        ]
                    }
                ],
                "subrace": [
                    {
                        "name": "Dune",
                        "source": "SandsOfDoom",
                        "edition": "one",
                        "raceName": "Dwarf",
                        "raceSource": "PHB",
                        "entries": [
                            "You dig sideways."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                species: [
                    Species(
                        name: "Sandfolk",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["You have been here all along."],
                    ),
                ],
                subspecies: [
                    Subspecies(
                        name: "Dune",
                        species: "Dwarf|PHB",
                        source: "SandsOfDoom",
                        edition: .modern,
                        entries: ["You dig sideways."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with recipes and rewards`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "recipe": [
                    {
                        "name": "Sand Tea",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "ingredients": [
                            "Sand",
                            "Tea"
                        ],
                        "instructions": [
                            "Strain."
                        ]
                    }
                ],
                "reward": [
                    {
                        "name": "Charm of Shade",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "type": "Charm",
                        "entries": [
                            "It is always a little cooler where you are."
                        ]
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                recipes: [
                    Recipe(
                        name: "Sand Tea",
                        source: "SandsOfDoom",
                        edition: .modern,
                        ingredients: ["Sand", "Tea"],
                        instructions: ["Strain."],
                    ),
                ],
                rewards: [
                    Reward(
                        name: "Charm of Shade",
                        source: "SandsOfDoom",
                        edition: .modern,
                        type: .charm,
                        entries: ["It is always a little cooler where you are."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Homebrew with decks and cards`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "sources": [
                        {
                            "json": "SandsOfDoom",
                            "abbreviation": "SoD'24",
                            "full": "Sands of Doom",
                            "version": "1.0"
                        }
                    ],
                    "dateAdded": 1763070112,
                    "dateLastModified": 1773323977,
                    "edition": "one"
                },
                "deck": [
                    {
                        "name": "Deck of Dunes",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "cards": [
                            "Mirage|Deck of Dunes|SandsOfDoom"
                        ]
                    }
                ],
                "card": [
                    {
                        "name": "Mirage",
                        "source": "SandsOfDoom",
                        "_edition": "one",
                        "set": "Deck of Dunes"
                    }
                ]
            }
            """,
            value: Homebrew(
                meta: .init(
                    sources: [.init(
                        source: "SandsOfDoom",
                        abbreviation: "SoD'24",
                        name: "Sands of Doom",
                        version: "1.0",
                    )],
                    added: Date(timeIntervalSince1970: 1_763_070_112),
                    lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                    edition: .one,
                ),
                decks: [
                    Deck(
                        name: "Deck of Dunes",
                        source: "SandsOfDoom",
                        edition: .modern,
                        cards: ["Mirage|Deck of Dunes|SandsOfDoom"],
                    ),
                ],
                cards: [
                    Card(name: "Mirage", source: "SandsOfDoom", edition: .modern, set: "Deck of Dunes"),
                ],
            ),
        )
    }
}

struct HomebrewMetaCodableTests {
    @Test
    func `Meta with required fields`() throws {
        try testCodable(
            json: """
            {
                "sources": [
                    {
                        "json": "SandsOfDoom",
                        "abbreviation": "SoD'24",
                        "full": "Sands of Doom",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "one"
            }
            """,
            value: Homebrew.Meta(sources: [
                .init(source: "SandsOfDoom",
                      abbreviation: "SoD'24",
                      name: "Sands of Doom",
                      version: "1.0"),
            ],
            added: Date(timeIntervalSince1970: 1_763_070_112),
            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
            edition: .one),
        )
    }

    @Test
    func `Meta with additional status fields`() throws {
        try testCodable(
            json: """
            {
                "sources": [
                    {
                        "json": "SandsOfDoom",
                        "abbreviation": "SoD'24",
                        "full": "Sands of Doom",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "_dateLastModifiedHash": "27d771d7e4",
                "status": "ready",
                "edition": "one"
            }
            """,
            value: Homebrew.Meta(sources: [
                .init(source: "SandsOfDoom",
                      abbreviation: "SoD'24",
                      name: "Sands of Doom",
                      version: "1.0"),
            ],
            added: Date(timeIntervalSince1970: 1_763_070_112),
            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
            lastModifiedHash: "27d771d7e4",
            status: .ready,
            edition: .one),
        )
    }

    @Test
    func `Meta for unlisted`() throws {
        try testCodable(
            json: """
            {
                "sources": [
                    {
                        "json": "SandsOfDoom",
                        "abbreviation": "SoD'24",
                        "full": "Sands of Doom",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "unlisted": true,
                "edition": "one"
            }
            """,
            value: Homebrew.Meta(sources: [
                .init(source: "SandsOfDoom",
                      abbreviation: "SoD'24",
                      name: "Sands of Doom",
                      version: "1.0"),
            ],
            added: Date(timeIntervalSince1970: 1_763_070_112),
            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
            isUnlisted: true,
            edition: .one),
        )
    }

    @Test
    func `Meta with psionic types`() throws {
        try testCodable(
            json: """
            {
                "sources": [
                    {
                        "json": "SandsOfDoom",
                        "abbreviation": "SoD'24",
                        "full": "Sands of Doom",
                        "version": "1.0"
                    }
                ],
                "psionicTypes": {
                    "GD": {
                        "full": "Greater Discipline",
                        "short": "G. Discipline",
                        "hasOrder": true
                    },
                    "LD": {
                        "full": "Lesser Discipline",
                        "short": "L. Discipline"
                    }
                },
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "one"
            }
            """,
            value: Homebrew.Meta(
                sources: [.init(
                    source: "SandsOfDoom",
                    abbreviation: "SoD'24",
                    name: "Sands of Doom",
                    version: "1.0",
                )],
                psionicTypes: [
                    .init(rawValue: "GD"): .init(
                        name: "Greater Discipline",
                        abbreviation: "G. Discipline",
                        hasOrder: true,
                    ),
                    .init(rawValue: "LD"): .init(name: "Lesser Discipline", abbreviation: "L. Discipline"),
                ],
                added: Date(timeIntervalSince1970: 1_763_070_112),
                lastModified: Date(timeIntervalSince1970: 1_773_323_977),
                edition: .one,
            ),
        )
    }

    @Test
    func `Meta with dependencies`() throws {
        try testCodable(
            json: """
            {
                "sources": [
                    {
                        "json": "SandsOfDoom",
                        "abbreviation": "SoD'24",
                        "full": "Sands of Doom",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "one",
                "dependencies": {
                    "monster": [
                        "MM",
                        "VRGR"
                    ]
                }
            }
            """,
            value: Homebrew.Meta(sources: [
                .init(source: "SandsOfDoom",
                      abbreviation: "SoD'24",
                      name: "Sands of Doom",
                      version: "1.0"),
            ],
            added: Date(timeIntervalSince1970: 1_763_070_112),
            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
            dependencies: [.creature: ["MM", "VRGR"]],
            edition: .one),
        )
    }

    @Test
    func `Meta with internalCopies`() throws {
        try testCodable(
            json: """
            {
                "sources": [
                    {
                        "json": "SandsOfDoom",
                        "abbreviation": "SoD'24",
                        "full": "Sands of Doom",
                        "version": "1.0"
                    }
                ],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "one",
                "internalCopies": [
                    "monster",
                    "monsterFluff"
                ]
            }
            """,
            value: Homebrew.Meta(sources: [
                .init(source: "SandsOfDoom",
                      abbreviation: "SoD'24",
                      name: "Sands of Doom",
                      version: "1.0"),
            ],
            added: Date(timeIntervalSince1970: 1_763_070_112),
            lastModified: Date(timeIntervalSince1970: 1_773_323_977),
            internalCopies: [.creature, .creatureFluff],
            edition: .one),
        )
    }
}

struct HomebrewMetaPsionicTypeCodableTests {
    @Test
    func `Psionic type with required fields`() throws {
        try testCodable(
            json: """
            {
                "full": "Lesser Discipline",
                "short": "L. Discipline"
            }
            """,
            value: Homebrew.Meta.PsionicType(name: "Lesser Discipline", abbreviation: "L. Discipline"),
        )
    }

    @Test
    func `Psionic type with all fields`() throws {
        try testCodable(
            json: """
            {
                "full": "Greater Discipline",
                "short": "G. Discipline",
                "color": "006dbd",
                "hasOrder": true,
                "isAltDisplay": true
            }
            """,
            value: Homebrew.Meta.PsionicType(
                name: "Greater Discipline",
                abbreviation: "G. Discipline",
                color: "006dbd",
                hasOrder: true,
                isOrderInParentheses: true,
            ),
        )
    }
}

struct HomebrewMetaSourceCodableTests {
    @Test
    func `Source with required fields`() throws {
        try testCodable(
            json: """
            {
                "json": "SandsOfDoom",
                "abbreviation": "SoD'24",
                "full": "Sands of Doom",
                "version": "1.0"
            }
            """,
            value: Homebrew.Meta.Source(source: "SandsOfDoom",
                                        abbreviation: "SoD'24",
                                        name: "Sands of Doom",
                                        version: "1.0"),
        )
    }

    @Test
    func `Source with all fields`() throws {
        try testCodable(
            json: """
            {
                "json": "SandsOfDoom",
                "abbreviation": "SoD'24",
                "color": "9a6633",
                "colorNight": "8a5b2d",
                "full": "Sands of Doom",
                "authors": [
                    "Fermin Caballero (MrRhexx)"
                ],
                "convertedBy": [
                    "JuliTutu",
                    "yonatands"
                ],
                "dateReleased": "2022-05-02",
                "version": "1.0",
                "url": "https://mrrhexx.store/products/sands-of-doom-pdf-version-copy?srsltid=AfmBOorDMpaEWnDbiPOqYGD0LS0WnTI4ZM4ahKWvg9Quy-NgSXRmpGc-"
            }
            """,
            value: Homebrew.Meta.Source(source: "SandsOfDoom",
                                        abbreviation: "SoD'24",
                                        color: "9a6633",
                                        colorNight: "8a5b2d",
                                        name: "Sands of Doom",
                                        authors: [
                                            "Fermin Caballero (MrRhexx)",
                                        ],
                                        convertedBy: [
                                            "JuliTutu",
                                            "yonatands",
                                        ],
                                        released: DateComponents(calendar: Calendar(identifier: .iso8601),
                                                                 year: 2022,
                                                                 month: 5,
                                                                 day: 2).date,
                                        version: "1.0",
                                        url: URL(
                                            string: "https://mrrhexx.store/products/sands-of-doom-pdf-version-copy?srsltid=AfmBOorDMpaEWnDbiPOqYGD0LS0WnTI4ZM4ahKWvg9Quy-NgSXRmpGc-",
                                        )),
        )
    }

    @Test
    func `Source for partnered content`() throws {
        try testCodable(
            json: """
            {
                "json": "FleeMortals",
                "abbreviation": "FM!",
                "full": "Flee, Mortals!",
                "version": "1.1",
                "partnered": true
            }
            """,
            value: Homebrew.Meta.Source(source: "FleeMortals",
                                        abbreviation: "FM!",
                                        name: "Flee, Mortals!",
                                        version: "1.1",
                                        isPartnered: true),
        )
    }
}

struct HomebrewMetaStatusCodableTests {
    @Test(arguments: Homebrew.Meta.Status.allCases)
    func `Homebrew statuses`(status: Homebrew.Meta.Status) throws {
        try testCodable(
            json: """
            "\(status.rawValue)"
            """,
            value: status,
        )
    }
}
