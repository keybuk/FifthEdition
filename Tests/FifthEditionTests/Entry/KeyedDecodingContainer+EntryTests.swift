//
//  KeyedDecodingContainer+EntryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerEntryTests {
    /// Value with an entry that is within an object of its own.
    struct Container: Codable, Equatable {
        enum CodingKeys: String, CodingKey {
            case goal
        }

        var goal: Entry?

        init(goal: Entry?) {
            self.goal = goal
        }

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            goal = try container.decodeNestedEntryIfPresent(forKey: .goal)
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeNestedEntryIfPresent(goal, forKey: .goal)
        }
    }

    @Test
    func `Entry within an object`() throws {
        try testCodable(
            json: """
            {
                "goal": {
                    "entry": "Survival and revenge"
                }
            }
            """,
            value: Container(goal: "Survival and revenge"),
        )
    }

    @Test
    func `No object`() throws {
        try testCodable(json: "{}", value: Container(goal: nil))
    }

    @Test(arguments: ["{\"goal\": {}}", "{\"goal\": null}", "{\"goal\": \"Survival\"}"])
    func `Object without an entry is not valid`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Container.self, from: Data(json.utf8))
        }
    }
}

struct KeyedDecodingContainerImageTests {
    /// Value with an image that is written as an entry.
    struct Container: Codable, Equatable {
        enum CodingKeys: String, CodingKey {
            case face
        }

        var face: Entry.Image?

        init(face: Entry.Image?) {
            self.face = face
        }

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            face = try container.decodeImageIfPresent(forKey: .face)
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeImageIfPresent(face, forKey: .face)
        }
    }

    @Test
    func `Image`() throws {
        try testCodable(
            json: """
            {
                "face": {
                    "type": "image",
                    "href": {
                        "type": "internal",
                        "path": "decks/sun.webp"
                    }
                }
            }
            """,
            value: Container(face: .init(href: .path("decks/sun.webp"))),
        )
    }

    @Test
    func `No image`() throws {
        try testCodable(json: "{}", value: Container(face: nil))
    }

    @Test(arguments: ["{\"face\": \"Sun\"}", "{\"face\": {\"type\": \"hr\"}}"])
    func `Entry that isn't an image is not valid`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Container.self, from: Data(json.utf8))
        }
    }
}
