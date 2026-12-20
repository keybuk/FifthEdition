//
//  ConditionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ConditionCodableTests {
    @Test(arguments: Condition.allCases)
    func `Condition is encoded as rawValue`(condition: Condition) throws {
        try testCodable(
            json: """
            "\(condition.rawValue)"
            """,
            value: condition,
        )
    }

    @Test
    func `Unknown condition is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "hungry"
            """,
            value: Condition(rawValue: "hungry"),
        )
    }
}

struct ConditionFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Condition.allCases)
    func `condition() formats capitalized name`(condition: Condition) {
        let formatter = Condition.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(condition)
        #expect(formatted == condition.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(condition)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.condition == condition)
    }

    @Test(arguments: Condition.allCases)
    func `condition() capitalizes name in English for other locales`(condition: Condition) {
        let formatter = Condition.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(condition)
        #expect(formatted == condition.rawValue.capitalized)

        let attributed = formatter.attributed.format(condition)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.condition == condition)
    }

    @Test(arguments: Condition.allCases)
    func `condition(case:) formats lowercased name`(condition: Condition) {
        let formatter = Condition.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(condition)
        #expect(formatted == condition.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(condition)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.condition == condition)
    }

    @Test(arguments: Condition.FormatStyle.Case.allCases)
    func `condition(case:) formats unknown name as written`(case: Condition.FormatStyle.Case) {
        let condition = Condition(rawValue: "McHungry")

        let formatter = Condition.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(condition)
        #expect(formatted == "McHungry")

        let attributed = formatter.attributed.format(condition)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.condition == condition)
    }
}

struct ConditionRawRepresentableTests {
    static let expectedValues: [(Condition, String)] = [
        (.blinded, "blinded"),
        (.charmed, "charmed"),
        (.deafened, "deafened"),
        (.exhaustion, "exhaustion"),
        (.frightened, "frightened"),
        (.grappled, "grappled"),
        (.incapacitated, "incapacitated"),
        (.invisible, "invisible"),
        (.paralyzed, "paralyzed"),
        (.petrified, "petrified"),
        (.poisoned, "poisoned"),
        (.prone, "prone"),
        (.restrained, "restrained"),
        (.stunned, "stunned"),
        (.unconscious, "unconscious"),
        (.disease, "disease"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(condition: Condition, rawValue: String) {
        #expect(Condition(rawValue: rawValue) == condition)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Condition(rawValue: "hungry") == Condition(rawValue: "hungry"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(condition: Condition, rawValue: String) {
        #expect(condition.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let condition = Condition(rawValue: "hungry")
        #expect(condition.rawValue == "hungry")
    }
}
