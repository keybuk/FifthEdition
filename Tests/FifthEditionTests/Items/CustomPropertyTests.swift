//
//  CustomPropertyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CustomPropertyCodableTests {
    @Test
    func `Properties of each kind`() throws {
        try testCodable(
            json: """
            {
                "Attuned": true,
                "Favored Animal": "Spider",
                "Rank": 3,
                "Share": 0.5
            }
            """,
            value: [
                "Attuned": .boolean(true),
                "Favored Animal": .string("Spider"),
                "Rank": .number(3),
                "Share": .number(0.5),
            ] as [String: CustomProperty],
        )
    }

    @Test(arguments: ["[1]", #"{"a": 1}"#, "null"])
    func `Value that isn't valid`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(CustomProperty.self, from: Data(json.utf8))
        }
    }
}

struct CustomPropertyLiteralTests {
    @Test
    func `Literals`() {
        #expect(true as CustomProperty == .boolean(true))
        #expect(3 as CustomProperty == .number(3))
        #expect(0.5 as CustomProperty == .number(0.5))
        #expect("Spider" as CustomProperty == .string("Spider"))
    }
}
