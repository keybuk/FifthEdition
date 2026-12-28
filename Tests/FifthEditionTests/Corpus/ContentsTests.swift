//
//  ContentsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/2/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ContentsCodableTests {
    @Test
    func `Contents with name only`() throws {
        try testCodable(
            json: """
            {
                "name": "The Basics"
            }
            """,
            value: Contents("The Basics"),
        )
    }

    @Test
    func `Contents with headers`() throws {
        try testCodable(
            json: """
            {
                "name": "The Basics",
                "headers": [
                    "What Does a DM Do?",
                    "Things You Need",
                    "Preparing a Session",
                    "How to Run a Session",
                    "Example of Play",
                    "Every DM Is Unique",
                    "Ensuring Fun for All"
                ]
            }
            """,
            value: Contents("The Basics",
                            headers: Header("What Does a DM Do?"),
                            Header("Things You Need"),
                            Header("Preparing a Session"),
                            Header("How to Run a Session"),
                            Header("Example of Play"),
                            Header("Every DM Is Unique"),
                            Header("Ensuring Fun for All")),
        )
    }

    @Test
    func `Contents with header at depth`() throws {
        try testCodable(
            json: """
            {
                "name": "Growing Your Franchise",
                "headers": [
                    "Company Positions",
                    {
                        "depth": 1,
                        "header": "Cartographer"
                    },
                ]
            }
            """,
            value: Contents("Growing Your Franchise",
                            headers: Header("Company Positions"),
                            Header("Cartographer", depth: 1)),
        )
    }

    @Test
    func `Contents with header at index`() throws {
        try testCodable(
            json: """
            {
                "name": "Equipment",
                "headers": [
                    {
                        "index": 1,
                        "header": "Trade Goods"
                    },
                ]
            }
            """,
            value: Contents("Equipment",
                            headers: Header("Trade Goods", index: 1)),
        )
    }

    @Test
    func `Contents with ordinal`() throws {
        try testCodable(
            json: """
            {
                "name": "The Colors of Magic",
                "ordinal": {
                    "type": "appendix"
                }
            }
            """,
            value: Contents("The Colors of Magic",
                            ordinal: .appendix()),
        )
    }

    @Test
    func `Contents with ordinal and integer identifier`() throws {
        try testCodable(
            json: """
            {
                "name": "Backgrounds",
                "ordinal": {
                    "type": "chapter",
                    "identifier": 5
                }
            }
            """,
            value: Contents("Backgrounds",
                            ordinal: .chapter(.number(5))),
        )
    }

    @Test
    func `Contents with ordinal and string identifier`() throws {
        try testCodable(
            json: """
            {
                "name": "Miscellaneous Creatures",
                "ordinal": {
                    "type": "appendix",
                    "identifier": "A"
                }
            }
            """,
            value: Contents("Miscellaneous Creatures",
                            ordinal: .appendix(.numeral("A"))),
        )
    }
}

struct HeaderCodableTests {
    @Test(arguments: [
        ("Aarakocra", #"{"header": "Aarakocra", "statblock": true}"#, nil),
        ("Dwarf (Duergar)", #"{"header": "Dwarf (Duergar)", "source": "MTF", "statblock": true}"#, "MTF"),
    ])
    func `Header of a stat block found by name`(header: String, json: String, source: String?) throws {
        try testCodable(json: json, value: Header(header, statblock: .named(source: source)))
    }

    @Test
    func `Header of the stat block of a creature`() throws {
        try testCodable(
            json: """
            {
                "header": "Blight, Tree",
                "depth": 1,
                "statblock": true,
                "tag": "creature",
                "uid": "Tree Blight|CoS",
                "index": 1
            }
            """,
            value: Header("Blight, Tree",
                          depth: 1,
                          index: 1,
                          statblock: .content(.content(.creature, name: "Tree Blight", source: "CoS"))),
        )
    }

    @Test
    func `Header of the stat block of an optional feature`() throws {
        try testCodable(
            json: """
            {
                "header": "Call of the Void",
                "statblock": true,
                "tag": "optfeature",
                "uid": "Call of the Void|WoW"
            }
            """,
            value: Header("Call of the Void",
                          statblock: .content(.content(.optionalFeature, name: "Call of the Void", source: "WoW"))),
        )
    }

    @Test
    func `Header of the stat block of a class`() throws {
        try testCodable(
            json: """
            {
                "header": "Druid",
                "statblock": true,
                "tag": "class",
                "uid": "Druid|WoW"
            }
            """,
            value: Header("Druid", statblock: .content(.characterClass(name: "Druid",
                                                                       source: "WoW",
                                                                       subclassName: nil,
                                                                       subclassSource: nil,
                                                                       feature: nil))),
        )
    }

    @Test
    func `Header of the stat block of a subclass`() throws {
        try testCodable(
            json: """
            {
                "header": "Arcana Domain (Cleric)",
                "statblock": true,
                "tag": "subclass",
                "uid": "arcana|cleric|xphb|au"
            }
            """,
            value: Header("Arcana Domain (Cleric)", statblock: .content(.subclass(name: "arcana",
                                                                                  className: "cleric",
                                                                                  classSource: "xphb",
                                                                                  source: "au"))),
        )
    }

    @Test
    func `Header with an unknown tag throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Header.self, from: Data("""
            {
                "header": "Peter Parker",
                "statblock": true,
                "tag": "SpideySense",
                "uid": "Peter Parker|MCU"
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        .area(id: "001"),
        .content(.book, name: "Player's Handbook", source: "PHB"),
        .subclass(name: "arcana", className: nil, classSource: nil, source: "au"),
    ] as [MarkupReference])
    func `Header of content that it can't refer to throws`(reference: MarkupReference) {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Header("Introduction", statblock: .content(reference)))
        }
    }
}

struct HeaderInitTests {
    @Test
    func `init(stringLiteral:) sets header`() {
        let header: Header = "Introduction"
        #expect(header.header == "Introduction")
    }
}
