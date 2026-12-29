//
//  CharacterClass+Requirements+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassRequirementsCodableTests {
    @Test
    func `Requirements with all properties`() throws {
        try testCodable(
            json: """
            {
                "cha": 13,
                "or": [
                    {
                        "str": 13,
                        "dex": 13
                    }
                ],
                "entries": [
                    "You must have made a pact with a patron."
                ]
            }
            """,
            value: CharacterClass.Requirements(
                abilities: [.charisma: 13],
                alternatives: [[.strength: 13, .dexterity: 13]],
                entries: ["You must have made a pact with a patron."],
            ),
        )
    }

    @Test
    func `Unknown requirement throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(CharacterClass.Requirements.self, from: Data(#"{"luck": 13}"#.utf8))
        }
    }
}
