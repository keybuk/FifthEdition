//
//  Recipe+Servings+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeServingsCodableTests {
    @Test
    func `Exact number`() throws {
        try testCodable(json: #"{"exact": 4}"#, value: Recipe.Servings(4...4))
    }

    @Test
    func `Range with a note`() throws {
        try testCodable(
            json: #"{"min": 4, "max": 6, "note": "as a snack"}"#,
            value: Recipe.Servings(4...6, note: "as a snack"),
        )
    }

    @Test(arguments: [#"{"min": 6, "max": 4}"#, #"{"min": 6}"#, "{}"])
    func `Malformed number`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Recipe.Servings.self, from: Data(json.utf8))
        }
    }
}
