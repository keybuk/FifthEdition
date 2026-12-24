//
//  KeyedDecodingContainer+SensesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerSensesTests {
    /// Value whose senses are coded with ``Swift/KeyedDecodingContainer/decodeSensesIfPresent(forKey:)``.
    struct Value: Codable, Equatable {
        enum CodingKeys: String, CodingKey {
            case senses
        }

        var senses: [Sense: Int]

        init(senses: [Sense: Int]) {
            self.senses = senses
        }

        init(from decoder: any Decoder) throws {
            senses = try decoder.container(keyedBy: CodingKeys.self).decodeSensesIfPresent(forKey: .senses)
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeSensesIfPresent(senses, forKey: .senses)
        }
    }

    @Test
    func `Senses and their ranges`() throws {
        try testCodable(
            json: """
            {
                "senses": [
                    {
                        "blindsight": 10,
                        "darkvision": 1000
                    }
                ]
            }
            """,
            value: Value(senses: [.blindsight: 10, .darkvision: 1000]),
        )
    }

    @Test
    func `No senses`() throws {
        try testCodable(json: "{}", value: Value(senses: [:]))
    }

    @Test(arguments: [
        #"{"senses": [{"spidey sense": 10}]}"#,
        #"{"senses": [{"darkvision": 60}, {"darkvision": 120}]}"#,
    ])
    func `Unknown and repeated senses throw`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Value.self, from: Data(json.utf8))
        }
    }
}
