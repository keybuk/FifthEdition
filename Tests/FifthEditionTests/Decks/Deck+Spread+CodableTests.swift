//
//  Deck+Spread+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeckSpreadCodableTests {
    @Test
    func `Spread with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "One-Card Spread",
                "source": "TD",
                "positions": [
                    {
                        "entries": [
                            "This is your fate."
                        ]
                    }
                ]
            }
            """,
            value: Deck.Spread(
                name: "One-Card Spread",
                source: "TD",
                positions: [.init(entries: ["This is your fate."])],
            ),
        )
    }

    @Test
    func `Spread with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Fortunes of Ravenloft",
                "source": "CoS",
                "page": 11,
                "entries": [
                    "The cards decide where things are."
                ],
                "seeAlsoAdventureHeader": [
                    "Fortunes of Ravenloft|CoS|2|Fortunes of Ravenloft"
                ],
                "seeAlsoBookHeader": [
                    "Tarokka Reading|RHW|6|Tarokka Readings"
                ],
                "positions": [
                    {
                        "name": "Strahd",
                        "entries": [
                            "Where he is waiting."
                        ],
                        "suits": [
                            "None",
                            "Stars"
                        ],
                        "outcomes": {
                            "adventure": {
                                "CoS": {
                                    "artifact|tarokka deck|cos": "7fe"
                                }
                            }
                        }
                    }
                ],
                "outcomes": {
                    "adventure": {
                        "CoS": {
                            "abjurer|tarokka deck|cos": "7f0"
                        }
                    },
                    "book": {
                        "RHW": {
                            "abjurer|tarokka deck|rhw": "123"
                        }
                    }
                }
            }
            """,
            value: Deck.Spread(
                name: "Fortunes of Ravenloft",
                source: "CoS",
                page: 11,
                entries: ["The cards decide where things are."],
                adventureSections: ["Fortunes of Ravenloft|CoS|2|Fortunes of Ravenloft"],
                bookSections: ["Tarokka Reading|RHW|6|Tarokka Readings"],
                positions: [
                    .init(
                        name: "Strahd",
                        entries: ["Where he is waiting."],
                        suits: [.unsuited, .stars],
                        outcomes: .init(adventures: ["CoS": ["Artifact|Tarokka Deck|CoS": "7fe"]]),
                    ),
                ],
                outcomes: .init(
                    adventures: ["CoS": ["Abjurer|Tarokka Deck|CoS": "7f0"]],
                    books: ["RHW": ["Abjurer|Tarokka Deck|RHW": "123"]],
                ),
            ),
        )
    }

    @Test(arguments: [
        // No positions.
        #"{"name": "Spread", "source": "TD"}"#,
        // Section without an adventure or book.
        #"{"name": "Spread", "source": "TD", "seeAlsoBookHeader": ["Spread"], "positions": []}"#,
        // Outcome for a card with no name.
        #"{"name": "Spread", "source": "TD", "positions": [], "outcomes": {"book": {"TD": {"|tarot deck|td": "1"}}}}"#,
    ])
    func `Spread that isn't valid throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Deck.Spread.self, from: Data(json.utf8))
        }
    }
}
