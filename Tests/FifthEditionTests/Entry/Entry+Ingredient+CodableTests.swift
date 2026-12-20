//
//  Entry+Ingredient+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryIngredientCodableTests {
    @Test
    func `Ingredient entry`() throws {
        try testCodable(
            json: """
            {
                "type": "ingredient",
                "entry": "{=amount1} cups flour, {=amount2} eggs",
                "amount1": 1.5,
                "amount2": 2
            }
            """,
            value: Entry.ingredient(.init(
                entry: "{=amount1} cups flour, {=amount2} eggs",
                amounts: [1: 1.5, 2: 2],
            )),
        )
    }

    @Test
    func `Ingredient with malformed amount`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "ingredient",
                "entry": "{=amountOne} cups flour",
                "amountOne": 1.5
            }
            """.utf8))
        }
    }
}
