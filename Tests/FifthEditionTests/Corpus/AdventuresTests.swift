//
//  AdventuresTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AdventuresCodableTests {
    static let adventure = Adventure(
        name: "Parker's Guide",
        id: "PGtE",
        source: "PGtE",
        group: .supplement,
        published: Date(timeIntervalSince1970: 0),
        level: .range(1...5),
        storyline: .init(rawValue: "SpideySense"),
        contents: [Contents("Web-Slinging")],
    )

    static let entries: [Entry] = [.section(.init(name: "Web-Slinging", entries: ["Thwip."]))]

    static let entriesJSON = """
    {
        "adventureData": [
            {
                "id": "PGtE",
                "source": "PGtE",
                "data": [
                    {
                        "type": "section",
                        "name": "Web-Slinging",
                        "entries": ["Thwip."]
                    }
                ]
            }
        ]
    }
    """

    @Test
    func `Adventures list`() throws {
        try testCodable(
            json: """
            {
                "adventure": [
                    {
                        "name": "Lost Mine of Phandelver",
                        "id": "LMoP",
                        "source": "LMoP",
                        "group": "supplement",
                        "contents": [],
                        "level": {
                            "start": 1,
                            "end": 5
                        },
                        "published": "2014-07-15",
                        "storyline": "Starter Set"
                    }
                ]
            }
            """,
            value: Adventures([
                Adventure(name: "Lost Mine of Phandelver",
                          id: "LMoP",
                          source: "LMoP",
                          group: .supplement,
                          published: #require(DateComponents(calendar: Calendar(identifier: .iso8601),
                                                             year: 2014,
                                                             month: 7,
                                                             day: 15).date),
                          level: .range(1...5),
                          storyline: .starterSet,
                          contents: []),
            ]),
        )
    }

    @Test
    func `Adventure with its text`() throws {
        var adventure = Self.adventure
        adventure.published = try #require(DateComponents(calendar: Calendar(identifier: .iso8601),
                                                          year: 2024,
                                                          month: 9,
                                                          day: 17).date)
        adventure.entries = Self.entries
        try testCodable(
            json: """
            {
                "adventure": [
                    {
                        "name": "Parker's Guide",
                        "id": "PGtE",
                        "source": "PGtE",
                        "group": "supplement",
                        "published": "2024-09-17",
                        "storyline": "SpideySense",
                        "level": {"start": 1, "end": 5},
                        "contents": [{"name": "Web-Slinging"}]
                    }
                ],
                "adventureData": [
                    {
                        "id": "PGtE",
                        "source": "PGtE",
                        "data": [
                            {
                                "type": "section",
                                "name": "Web-Slinging",
                                "entries": ["Thwip."]
                            }
                        ]
                    }
                ]
            }
            """,
            value: Adventures([adventure]),
        )
    }

    @Test
    func `Text is added to the adventure from the configuration`() throws {
        var other = Self.adventure
        other.id = "SpideySense"
        var adventure = Self.adventure
        adventure.entries = Self.entries

        let adventures = try JSONDecoder().decode(
            Adventures.self,
            from: Data(Self.entriesJSON.utf8),
            configuration: [other, Self.adventure],
        )
        #expect(adventures == [adventure])
    }

    @Test
    func `Text of an unknown adventure throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Adventures.self, from: Data(Self.entriesJSON.utf8))
        }
    }

    @Test
    func `Neither adventures nor text throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Adventures.self, from: Data("{}".utf8), configuration: [Self.adventure])
        }
    }
}

struct AdventuresTests {
    @Test
    func `entriesPath(for:) returns the path with the identifier in lowercase`() {
        let adventure = Adventure(
            name: "Parker's Guide",
            id: "PGtE",
            source: "PGtE",
            group: .supplement,
            published: Date(timeIntervalSince1970: 0),
            level: .range(1...5),
            storyline: .init(rawValue: "SpideySense"),
        )
        #expect(Adventures.entriesPath(for: adventure) == "data/adventure/adventure-pgte.json")
    }
}
