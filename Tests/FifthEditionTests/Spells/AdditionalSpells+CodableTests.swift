//
//  AdditionalSpells+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AdditionalSpellsCodableTests {
    @Test
    func `Known cantrip`() throws {
        try testCodable(
            json: """
            {
                "known": {
                    "_": [
                        "light|phb#c"
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [.init([.spell("Light|PHB", level: 0)], access: .known)]),
        )
    }

    @Test
    func `Prepared spells by level`() throws {
        try testCodable(
            json: """
            {
                "prepared": {
                    "3": [
                        "bless|xphb"
                    ],
                    "5": [
                        "aid|xphb"
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [
                .init([.spell("Bless|XPHB")], access: .prepared, level: .level(3)),
                .init([.spell("Aid|XPHB")], access: .prepared, level: .level(5)),
            ]),
        )
    }

    @Test
    func `Expanded spells by spell level`() throws {
        try testCodable(
            json: """
            {
                "expanded": {
                    "s1": [
                        "shield|phb"
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [.init([.spell("Shield|PHB")], access: .expanded, level: .spellLevel(1))]),
        )
    }

    @Test
    func `Every spell matching a filter`() throws {
        try testCodable(
            json: """
            {
                "expanded": {
                    "_": [
                        {
                            "all": "level=1;2|class=Cleric"
                        }
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [.init([.matching(filter: "level=1;2|class=Cleric")], access: .expanded)]),
        )
    }

    @Test
    func `Choice of spells matching a filter`() throws {
        try testCodable(
            json: """
            {
                "known": {
                    "_": [
                        {
                            "choose": "level=0|class=Druid",
                            "count": 2
                        },
                        {
                            "choose": "level=1|class=Druid"
                        }
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [
                .init(
                    [
                        .matching(filter: "level=0|class=Druid", count: 2),
                        .matching(filter: "level=1|class=Druid", count: 1),
                    ],
                    access: .known,
                ),
            ]),
        )
    }

    @Test
    func `Choice of particular spells`() throws {
        try testCodable(
            json: """
            {
                "known": {
                    "_": [
                        {
                            "choose": {
                                "from": [
                                    "hex|phb",
                                    "light|phb#c"
                                ],
                                "count": 2
                            }
                        }
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [
                .init([.choice([.init("Hex|PHB"), .init("Light|PHB", level: 0)], count: 2)], access: .known),
            ]),
        )
    }

    @Test
    func `Frequencies`() throws {
        try testCodable(
            json: """
            {
                "innate": {
                    "_": {
                        "_": [
                            "light|phb#c"
                        ],
                        "will": [
                            "message|phb"
                        ],
                        "ritual": [
                            "identify|phb"
                        ],
                        "daily": {
                            "1": [
                                "sleep|phb"
                            ],
                            "1e": [
                                "fly|phb"
                            ]
                        },
                        "rest": {
                            "1": [
                                "blur|phb"
                            ]
                        },
                        "limited": {
                            "3": [
                                "wish|phb"
                            ]
                        }
                    }
                }
            }
            """,
            value: AdditionalSpells(grants: [
                .init([.spell("Light|PHB", level: 0)], access: .innate),
                .init([.spell("Message|PHB")], access: .innate, frequency: .atWill),
                .init([.spell("Identify|PHB")], access: .innate, frequency: .ritual),
                .init([.spell("Sleep|PHB")], access: .innate, frequency: .daily(1)),
                .init([.spell("Fly|PHB")], access: .innate, frequency: .daily(.init(.number(1), isEach: true))),
                .init([.spell("Blur|PHB")], access: .innate, frequency: .rest(1)),
                .init([.spell("Wish|PHB")], access: .innate, frequency: .limited(3)),
            ]),
        )
    }

    @Test
    func `Uses that depend on the character`() throws {
        try testCodable(
            json: """
            {
                "innate": {
                    "_": {
                        "daily": {
                            "pb": [
                                "fly|phb"
                            ],
                            "halfPbe": [
                                "blur|phb"
                            ],
                            "wis": [
                                "sleep|phb"
                            ],
                            "mod": [
                                "wish|phb"
                            ]
                        }
                    }
                }
            }
            """,
            value: AdditionalSpells(grants: [
                .init([.spell("Fly|PHB")], access: .innate, frequency: .daily(.init(.proficiencyBonus))),
                .init(
                    [.spell("Blur|PHB")],
                    access: .innate,
                    frequency: .daily(.init(.halfProficiencyBonus, isEach: true)),
                ),
                .init([.spell("Sleep|PHB")], access: .innate, frequency: .daily(.init(.modifier(.wisdom)))),
                .init([.spell("Wish|PHB")], access: .innate, frequency: .daily(.init(.spellcastingModifier))),
            ]),
        )
    }

    @Test
    func `Resource`() throws {
        try testCodable(
            json: """
            {
                "resourceName": "Ki",
                "innate": {
                    "3": {
                        "resource": {
                            "2": [
                                "darkness|phb"
                            ]
                        }
                    }
                }
            }
            """,
            value: AdditionalSpells(resourceName: "Ki",
                                    grants: [
                                        .init(
                                            [.spell("Darkness|PHB")],
                                            access: .innate,
                                            level: .level(3),
                                            frequency: .resource(2),
                                        ),
                                    ]),
        )
    }

    @Test
    func `Spell cast at a higher level`() throws {
        try testCodable(
            json: """
            {
                "innate": {
                    "3": {
                        "daily": {
                            "1": [
                                "hellish rebuke|phb#2"
                            ]
                        }
                    }
                }
            }
            """,
            value: AdditionalSpells(grants: [
                .init(
                    [.spell("Hellish Rebuke|PHB", level: 2)],
                    access: .innate,
                    level: .level(3),
                    frequency: .daily(1),
                ),
            ]),
        )
    }

    @Test
    func `Name and ability`() throws {
        try testCodable(
            json: """
            {
                "name": "Air",
                "ability": "con",
                "known": {
                    "_": [
                        "gust|xge#c"
                    ]
                }
            }
            """,
            value: AdditionalSpells(name: "Air",
                                    ability: .choice([.constitution]),
                                    grants: [.init([.spell("Gust|XGE", level: 0)], access: .known)]),
        )
    }

    @Test
    func `Choice of ability`() throws {
        try testCodable(
            json: """
            {
                "ability": {
                    "choose": [
                        "int",
                        "wis"
                    ]
                },
                "known": {
                    "_": [
                        "gust|xge#c"
                    ]
                }
            }
            """,
            value: AdditionalSpells(ability: .choice([.intelligence, .wisdom]),
                                    grants: [.init([.spell("Gust|XGE", level: 0)], access: .known)]),
        )
    }

    @Test
    func `Inherited ability`() throws {
        try testCodable(
            json: """
            {
                "ability": "inherit",
                "known": {
                    "_": [
                        "gust|xge#c"
                    ]
                }
            }
            """,
            value: AdditionalSpells(ability: .inherited,
                                    grants: [.init([.spell("Gust|XGE", level: 0)], access: .known)]),
        )
    }

    @Test
    func `Source defaults to the Player's Handbook`() throws {
        try testCodable(
            json: """
            {
                "known": {
                    "_": [
                        "light#c"
                    ]
                }
            }
            """,
            value: AdditionalSpells(grants: [.init([.spell("Light|PHB", level: 0)], access: .known)]),
            encodedJson: """
            {
                "known": {
                    "_": [
                        "light|phb#c"
                    ]
                }
            }
            """,
        )
    }

    @Test(arguments: [
        #"{"known": {"x": ["light"]}}"#,
        #"{"known": {"_": {"hourly": ["light"]}}}"#,
        #"{"known": {"_": {"daily": {"lots": ["light"]}}}}"#,
        #"{"known": {"_": ["light#x"]}}"#,
        #"{"ability": "luck"}"#,
    ])
    func `Unknown value throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(AdditionalSpells.self, from: Data(json.utf8))
        }
    }
}
