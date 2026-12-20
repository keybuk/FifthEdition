//
//  Entry+Link+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryLinkCodableTests {
    @Test
    func `Internal link entry`() throws {
        try testCodable(
            json: """
            {
                "type": "link",
                "entry": "Fireball",
                "href": {
                    "type": "internal",
                    "path": "spells.html",
                    "hash": "fireball_phb",
                    "hashPreEncoded": true,
                    "subhashes": [
                        {
                            "key": "filter",
                            "values": ["a", "b"]
                        },
                        {
                            "key": "page",
                            "values": ["2"],
                            "preEncoded": true
                        }
                    ],
                    "hover": {
                        "page": 241,
                        "source": "PHB"
                    }
                }
            }
            """,
            value: Entry.link(.init(
                entry: "Fireball",
                href: .internal(.init(
                    path: "spells.html",
                    hash: "fireball_phb",
                    hashPreEncoded: true,
                    subhashes: [
                        .init(key: "filter", values: ["a", "b"]),
                        .init(key: "page", values: ["2"], preEncoded: true),
                    ],
                    hover: .init(page: 241, source: "PHB"),
                )),
            )),
        )
    }

    @Test
    func `Internal link entry with single subhash value`() throws {
        try testCodable(
            json: """
            {
                "type": "link",
                "entry": "Fireball",
                "href": {
                    "type": "internal",
                    "path": "spells.html",
                    "subhashes": [
                        {
                            "key": "page",
                            "value": "2"
                        }
                    ]
                }
            }
            """,
            value: Entry.link(.init(
                entry: "Fireball",
                href: .internal(.init(
                    path: "spells.html",
                    subhashes: [
                        .init(key: "page", values: ["2"]),
                    ],
                )),
            )),
            encodedJson: """
            {
                "type": "link",
                "entry": "Fireball",
                "href": {
                    "type": "internal",
                    "path": "spells.html",
                    "subhashes": [
                        {
                            "key": "page",
                            "values": ["2"]
                        }
                    ]
                }
            }
            """,
        )
    }

    @Test
    func `External link entry`() throws {
        try testCodable(
            json: """
            {
                "type": "link",
                "entry": "D&D Beyond",
                "href": {
                    "type": "external",
                    "url": "https://www.dndbeyond.com/"
                }
            }
            """,
            value: Entry.link(.init(
                entry: "D&D Beyond",
                href: .external(#require(URL(string: "https://www.dndbeyond.com/"))),
            )),
        )
    }
}
