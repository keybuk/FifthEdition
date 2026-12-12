//
//  DynamicCodingKeyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/13/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DynamicCodingKeyTests {
    struct Hobbit: Equatable, Codable {
        var frodo: Int
        var bilbo: Int

        init(frodo: Int, bilbo: Int) {
            self.frodo = frodo
            self.bilbo = bilbo
        }

        typealias CodingKeys = DynamicCodingKey

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            frodo = try container.decode(Int.self, forKey: CodingKeys("frodo"))
            bilbo = try container.decode(Int.self, forKey: CodingKeys("bilbo"))
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(frodo, forKey: CodingKeys("frodo"))
            try container.encode(bilbo, forKey: CodingKeys("bilbo"))
        }
    }

    @Test
    func `Implement Codable with DynamicCodingKey`() throws {
        try testCodable(
            json: """
            {
                "frodo": 33,
                "bilbo": 111
            }
            """,
            value: Hobbit(
                frodo: 33,
                bilbo: 111,
            ),
        )
    }
}
