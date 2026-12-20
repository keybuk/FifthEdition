//
//  SenseTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SenseCodableTests {
    static let expectedCoding: [(Sense, String)] = [
        (.blindsight, "B"),
        (.darkvision, "D"),
        (.superiorDarkvision, "SD"),
        (.tremorsense, "T"),
        (.truesight, "U"),
    ]

    @Test(arguments: Sense.allCases)
    func `Sense encodes as rawValue`(sense: Sense) throws {
        try testCodable(
            json: """
            "\(sense.rawValue)"
            """,
            value: sense,
        )
    }

    @Test
    func `Unknown sense is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "custardsense"
            """,
            value: Sense(rawValue: "custardsense"),
        )
    }

    @Test(arguments: expectedCoding)
    func `Sense encodes as tag`(sense: Sense, codingValue: String) throws {
        try testCodable(
            json: """
            "\(codingValue)"
            """,
            value: sense,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown sense tag throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Sense.self, from: Data("""
            "X"
            """.utf8), configuration: .tag)
        }
    }
}

struct SenseFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Sense.allCases)
    func `sense() formats capitalized name`(sense: Sense) {
        let formatter = Sense.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sense)
        #expect(formatted == sense.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(sense)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.sense == sense)
    }

    @Test(arguments: Sense.allCases)
    func `sense(case:) formats lowercased name`(sense: Sense) {
        let formatter = Sense.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(sense)
        #expect(formatted == sense.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(sense)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.sense == sense)
    }

    @Test(arguments: Sense.FormatStyle.Case.allCases)
    func `sense(case:) formats unknown name as written`(case: Sense.FormatStyle.Case) {
        let sense = Sense(rawValue: "SpideySense")

        let formatter = Sense.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(sense)
        #expect(formatted == "SpideySense")

        let attributed = formatter.attributed.format(sense)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.sense == sense)
    }
}
