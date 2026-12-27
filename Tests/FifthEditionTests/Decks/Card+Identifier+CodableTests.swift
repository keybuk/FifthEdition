//
//  Card+Identifier+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CardIdentifierCodableTests {
    @Test
    func `Key of a dictionary is lowercase`() throws {
        try testCodable(
            json: """
            {
                "artifact|tarokka deck|cos": "7fe"
            }
            """,
            value: ["Artifact|Tarokka Deck|CoS": "7fe"] as [Card.Identifier: String],
        )
    }

    @Test
    func `Key that isn't an identifier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode([Card.Identifier: String].self, from: Data(#"{"|tarokka deck|cos": "7fe"}"#.utf8))
        }
    }
}
