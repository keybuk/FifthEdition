//
//  ActivationTimeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ActivationTimeCodableTests {
    @Test
    func `Reaction time with condition`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "reaction",
                "condition": "which you take when you see a creature casting a spell",
                "note": "a note"
            }
            """,
            value: ActivationTime(
                .reaction,
                number: 1,
                condition: "which you take when you see a creature casting a spell",
                note: "a note",
            ),
        )
    }

    @Test
    func `Bonus action time`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "bonus"
            }
            """,
            value: ActivationTime(.bonusAction, number: 1),
        )
    }

    @Test
    func `Time in a unit from homebrew`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "SpideySense"
            }
            """,
            value: ActivationTime(.init(rawValue: "SpideySense"), number: 1),
        )
    }

    @Test(arguments: [
        (ActivationTime.Unit.free, "Free"),
        (.varies, "Varies"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ])
    func `Time without an amount as string`(unit: ActivationTime.Unit, string: String) throws {
        try testCodable(
            json: """
            "\(string)"
            """,
            value: ActivationTime(unit),
        )
    }

    @Test
    func `Time without an amount encodes its condition and note`() throws {
        try testCodable(
            json: """
            {
                "unit": "Varies",
                "condition": "a condition",
                "note": "a note"
            }
            """,
            value: ActivationTime(.varies, condition: "a condition", note: "a note"),
        )
    }

    @Test(arguments: ["action", "minute"])
    func `Unit that needs an amount as string throws an error`(string: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ActivationTime.self, from: Data("\"\(string)\"".utf8))
        }
    }
}

struct ActivationTimeComparableTests {
    static let ordered: [ActivationTime] = [
        ActivationTime(.free),
        ActivationTime(.action),
        ActivationTime(.action, number: 1),
        ActivationTime(.action, number: 1, condition: "a condition"),
        ActivationTime(.action, number: 1, condition: "a condition", note: "a note"),
        ActivationTime(.action, number: 2),
        ActivationTime(.bonusAction, number: 1),
        ActivationTime(.reaction, number: 1),
        ActivationTime(.round, number: 1),
        ActivationTime(.minute, number: 1),
        ActivationTime(.minute, number: 10),
        ActivationTime(.hour, number: 1),
        ActivationTime(.hour, number: 8),
        ActivationTime(.varies),
        ActivationTime(.special),
        ActivationTime(.init(rawValue: "attack"), number: 1),
        ActivationTime(.init(rawValue: "attack"), number: 2),
        ActivationTime(.init(rawValue: "week"), number: 1),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: ActivationTime) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: ActivationTime),
        rhs: (offset: Int, element: ActivationTime),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: ActivationTime) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}

struct ActivationTimeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (ActivationTime(.free), "Free"),
        (ActivationTime(.action, number: 1), "Action"),
        (ActivationTime(.bonusAction, number: 1), "Bonus Action"),
        (ActivationTime(.reaction, number: 1), "Reaction"),
        (ActivationTime(.action, number: 2), "2 Actions"),
        (ActivationTime(.round, number: 1), "1 round"),
        (ActivationTime(.round, number: 2), "2 rounds"),
        (ActivationTime(.minute, number: 1), "1 minute"),
        (ActivationTime(.minute, number: 10), "10 minutes"),
        (ActivationTime(.hour, number: 1), "1 hour"),
        (ActivationTime(.hour, number: 8), "8 hours"),
        (ActivationTime(.varies), "Varies"),
        (ActivationTime(.special), "Special"),
    ])
    func `activationTime() formats capitalized time`(time: ActivationTime, expected: String) {
        let formatter = ActivationTime.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(time)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(time)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == time)
    }

    @Test(arguments: [
        (ActivationTime(.free), "free"),
        (ActivationTime(.action, number: 1), "action"),
        (ActivationTime(.bonusAction, number: 1), "bonus action"),
        (ActivationTime(.reaction, number: 1), "reaction"),
        (ActivationTime(.action, number: 2), "2 actions"),
        (ActivationTime(.minute, number: 10), "10 minutes"),
        (ActivationTime(.varies), "varies"),
        (ActivationTime(.special), "special"),
    ])
    func `activationTime(case:) formats lowercased time`(time: ActivationTime, expected: String) {
        let formatter = ActivationTime.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(time)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(time)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == time)
    }

    @Test(arguments: [
        (ActivationTime.FormatStyle.Case.capitalized, ActivationTime(.action, number: 1), "1 Action"),
        (ActivationTime.FormatStyle.Case.capitalized, ActivationTime(.bonusAction, number: 1), "1 Bonus Action"),
        (ActivationTime.FormatStyle.Case.capitalized, ActivationTime(.reaction, number: 1), "1 Reaction"),
        (ActivationTime.FormatStyle.Case.lowercased, ActivationTime(.action, number: 1), "1 action"),
        (ActivationTime.FormatStyle.Case.lowercased, ActivationTime(.bonusAction, number: 1), "1 bonus action"),
        (ActivationTime.FormatStyle.Case.lowercased, ActivationTime(.reaction, number: 1), "1 reaction"),
        (ActivationTime.FormatStyle.Case.lowercased, ActivationTime(.minute, number: 1), "1 minute"),
    ])
    func `activationTime(case:singular:) formats number of a single action`(
        case: ActivationTime.FormatStyle.Case,
        time: ActivationTime,
        expected: String,
    ) {
        let formatter = ActivationTime.FormatStyle(case: `case`, singular: .counted).locale(Self.locale)
        let formatted = formatter.format(time)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(time)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == time)
    }

    @Test(arguments: [
        (ActivationTime(.action), "Action"),
        (ActivationTime(.round), "round"),
        (ActivationTime(.minute), "minute"),
        (ActivationTime(.hour), "hour"),
    ])
    func `activationTime() formats time without number`(time: ActivationTime, expected: String) {
        let formatter = ActivationTime.FormatStyle(singular: .counted).locale(Self.locale)
        let formatted = formatter.format(time)
        #expect(formatted == expected)
    }

    @Test(arguments: ActivationTime.FormatStyle.Case.allCases, [
        (ActivationTime(.init(rawValue: "attack"), number: 1), "1 attack"),
        (ActivationTime(.init(rawValue: "attack"), number: 2), "2 attacks"),
        (ActivationTime(.init(rawValue: "free action"), number: 1), "1 free action"),
        (ActivationTime(.init(rawValue: "SpideySense")), "SpideySense"),
    ])
    func `activationTime(case:) formats time in a unit from homebrew as written`(
        case: ActivationTime.FormatStyle.Case,
        example: (time: ActivationTime, expected: String),
    ) {
        let formatter = ActivationTime.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(example.time)
        #expect(formatted == example.expected)

        let attributed = formatter.attributed.format(example.time)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == example.time)
    }

    @Test
    func `activationTime() formats condition`() {
        let time = ActivationTime(
            .reaction,
            number: 1,
            condition: "which you take when you are hit by an {@action attack}",
        )
        let formatter = ActivationTime.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(time)
        #expect(formatted == "Reaction, which you take when you are hit by an attack")

        let attributed = formatter.attributed.format(time)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == time)
    }

    @Test
    func `activationTime() formats note`() {
        let time = ActivationTime(.hour, number: 8, note: "Enrichment")
        let formatter = ActivationTime.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(time)
        #expect(formatted == "8 hours (Enrichment)")
    }

    @Test
    func `activationTime(case:singular:) returns format style`() {
        let time = ActivationTime(.bonusAction, number: 1)
        #expect(time.formatted(.activationTime().locale(Self.locale)) == "Bonus Action")
        #expect(
            time.formatted(.activationTime(case: .lowercased, singular: .counted).locale(Self.locale))
                == "1 bonus action",
        )
    }
}

struct ActivationTimeListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `activationTimes() formats activation time`() {
        let time = ActivationTime(.action, number: 1)
        let formatter: ActivationTime.ListFormatStyle<[ActivationTime]> = .activationTimes().locale(Self.locale)
        let formatted = formatter.format([time])
        #expect(formatted == "Action")

        let attributed = formatter.attributed.format([time])
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == time)
    }

    @Test
    func `activationTimes() formats activation times in order`() {
        let times: Set<ActivationTime> = [
            ActivationTime(.minute, number: 1),
            ActivationTime(.action, number: 1),
        ]
        let formatter: ActivationTime.ListFormatStyle<Set<ActivationTime>> = .activationTimes().locale(Self.locale)
        #expect(formatter.format(times) == "Action or 1 minute")
    }

    @Test
    func `activationTimes(memberStyle:) formats activation times in style`() {
        let times = [
            ActivationTime(.action, number: 1),
            ActivationTime(.minute, number: 1),
        ]
        let formatter: ActivationTime.ListFormatStyle<[ActivationTime]> = .activationTimes(
            memberStyle: .activationTime(case: .lowercased, singular: .counted),
        )
        .locale(Self.locale)
        #expect(formatter.format(times) == "1 action or 1 minute")
    }
}
