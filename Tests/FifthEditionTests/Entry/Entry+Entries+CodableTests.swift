//
//  Entry+Entries+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryEntriesCodableTests {
    @Test
    func `Entries entry`() throws {
        try testCodable(
            json: """
            {
                "type": "entries",
                "name": "Sunlight Sensitivity",
                "entries": [
                    "While in sunlight, the kobold has disadvantage on attack rolls.",
                    {
                        "type": "entries",
                        "entries": [
                            "Nested paragraph."
                        ]
                    }
                ]
            }
            """,
            value: Entry.entries(.init(
                name: "Sunlight Sensitivity",
                entries: [
                    "While in sunlight, the kobold has disadvantage on attack rolls.",
                    .entries(.init(entries: ["Nested paragraph."])),
                ],
            )),
        )
    }

    @Test
    func `Entries with common properties`() throws {
        try testCodable(
            json: """
            {
                "type": "entries",
                "name": "Fireball",
                "entries": [],
                "alias": ["Ball of Fire"],
                "style": "text-center",
                "source": "PHB",
                "page": 241,
                "srd": "Fire Ball",
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "id": "001"
            }
            """,
            value: Entry.entries(.init(
                name: "Fireball",
                source: "PHB",
                page: 241,
                inSrd: .presentAs("Fire Ball"),
                inSrd52: .present,
                inBasicRules: true,
                inBasicRules2024: true,
                id: "001",
                entries: [],
                alias: ["Ball of Fire"],
                style: .centered,
            )),
        )
    }

    @Test
    func `Section entry`() throws {
        try testCodable(
            json: """
            {
                "type": "section",
                "name": "Chapter 1",
                "entries": ["Text."]
            }
            """,
            value: Entry.section(.init(name: "Chapter 1", entries: ["Text."])),
        )
    }

    @Test(arguments: [
        ("inline", Entry.inline(.init(entries: ["a", "b"]))),
        ("inlineBlock", Entry.inlineBlock(.init(entries: ["a", "b"]))),
        ("inset", Entry.inset(.init(entries: ["a", "b"]))),
        ("insetReadaloud", Entry.insetReadaloud(.init(entries: ["a", "b"]))),
        ("variant", Entry.variant(.init(entries: ["a", "b"]))),
        ("variantInner", Entry.variantInner(.init(entries: ["a", "b"]))),
        ("variantSub", Entry.variantSub(.init(entries: ["a", "b"]))),
        ("actions", Entry.actions(.init(entries: ["a", "b"]))),
    ])
    func `Entries-like entry`(type: String, value: Entry) throws {
        try testCodable(
            json: """
            {
                "type": "\(type)",
                "entries": ["a", "b"]
            }
            """,
            value: value,
        )
    }
}
