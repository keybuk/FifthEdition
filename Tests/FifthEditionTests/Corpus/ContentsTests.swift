//
//  ContentsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/2/26.
//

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
}

struct HeaderInitTests {
    @Test
    func `init(stringLiteral:) sets header`() {
        let header: Header = "Introduction"
        #expect(header.header == "Introduction")
    }
}
