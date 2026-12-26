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
