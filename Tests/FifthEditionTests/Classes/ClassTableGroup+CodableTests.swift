//
//  ClassTableGroup+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ClassTableGroupCodableTests {
    @Test
    func `Group with rows of entries`() throws {
        try testCodable(
            json: """
            {
                "colLabels": [
                    "Rages",
                    "Rage Damage"
                ],
                "rows": [
                    [
                        2,
                        {
                            "type": "bonus",
                            "value": 2
                        }
                    ],
                    [
                        "Unlimited",
                        {
                            "type": "bonus",
                            "value": 4
                        }
                    ]
                ]
            }
            """,
            value: ClassTableGroup(
                columns: ["Rages", "Rage Damage"],
                rows: .entries([
                    [.integer(2), .bonus(.init(value: 2))],
                    [.string("Unlimited"), .bonus(.init(value: 4))],
                ]),
            ),
        )
    }

    @Test
    func `Group with spell slots`() throws {
        try testCodable(
            json: """
            {
                "title": "Spell Slots per Spell Level",
                "subclasses": [
                    {
                        "name": "Eldritch Knight",
                        "source": "PHB"
                    }
                ],
                "colLabels": [
                    "{@filter 1st|spells|level=1|class=Wizard}",
                    "{@filter 2nd|spells|level=2|class=Wizard}"
                ],
                "rowsSpellProgression": [
                    [
                        4,
                        0
                    ],
                    [
                        4,
                        2
                    ]
                ]
            }
            """,
            value: ClassTableGroup(
                title: "Spell Slots per Spell Level",
                subclasses: ["Eldritch Knight|PHB"],
                columns: ["{@filter 1st|spells|level=1|class=Wizard}", "{@filter 2nd|spells|level=2|class=Wizard}"],
                rows: .spellSlots([[4, 0], [4, 2]]),
            ),
        )
    }

    @Test
    func `Group without rows throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ClassTableGroup.self, from: Data(#"{"colLabels": ["Rages"]}"#.utf8))
        }
    }
}
