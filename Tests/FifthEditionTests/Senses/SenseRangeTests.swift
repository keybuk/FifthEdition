//
//  SenseRangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SenseRangeCodableTests {
    @Test
    func `Sense range encodes string`() throws {
        try testCodable(
            json: """
            "blindsight 60 ft."
            """,
            value: SenseRange.sense(.blindsight, range: 60),
        )
    }

    @Test
    func `Sense range encodes note in description`() throws {
        try testCodable(
            json: """
            "blindsight 60 ft. (blind beyond this radius)"
            """,
            value: SenseRange.sense(.blindsight, range: 60, note: "(blind beyond this radius)"),
        )
    }

    @Test
    func `Sense range encodes unknown sense`() throws {
        try testCodable(
            json: """
            "custardsense 60 ft."
            """,
            value: SenseRange.sense(Sense(rawValue: "custardsense"), range: 60),
        )
    }

    @Test
    func `Sense range encodes special`() throws {
        try testCodable(
            json: """
            "can smell custard"
            """,
            value: SenseRange.special("can smell custard"),
        )
    }
}

struct SenseRangeComparableTests {
    @Test
    func `sense(:_) compare by value`() {
        #expect(SenseRange.sense(.blindsight, range: 60, note: nil) < SenseRange.sense(
            .darkvision,
            range: 60,
            note: nil,
        ))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(SenseRange.special("a") < SenseRange.special("b"))
    }

    @Test
    func `sense(:_) compares less than special(:_)`() {
        #expect(SenseRange.sense(.blindsight, range: 60, note: nil) < SenseRange.special("a"))
    }

    static let ordered: [SenseRange] = [
        .sense(.blindsight, range: 60),
        .sense(.darkvision, range: 60),
        .sense(.darkvision, range: 60, note: "a"),
        .sense(.darkvision, range: 60, note: "b"),
        .sense(.darkvision, range: 120),
        .sense(.superiorDarkvision, range: 120),
        .sense(.tremorsense, range: 30),
        .sense(.truesight, range: 60),
        .special("a"),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: SenseRange) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: SenseRange),
        rhs: (offset: Int, element: SenseRange),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: SenseRange) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct SenseRangeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `sense() formats capitalized name and range`() throws {
        let senseRange = SenseRange.sense(.blindsight, range: 60)

        let formatter = SenseRange.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(senseRange)
        #expect(formatted == "Blindsight 60 ft.")

        let attributed = formatter.attributed.format(senseRange)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.senseRange == senseRange)

        let range = try #require(attributed.range(of: "Blindsight"))
        #expect(attributed[range].sense == .blindsight)
    }

    @Test
    func `sense(case:) formats lowercased name and range`() throws {
        let senseRange = SenseRange.sense(.blindsight, range: 60)

        let formatter = SenseRange.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(senseRange)
        #expect(formatted == "blindsight 60 ft.")

        let attributed = formatter.attributed.format(senseRange)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.senseRange == senseRange)

        let range = try #require(attributed.range(of: "blindsight"))
        #expect(attributed[range].sense == .blindsight)
    }

    @Test
    func `sense() formats capitalized name and range with note`() throws {
        let senseRange = SenseRange.sense(.darkvision, range: 300, note: "(including magical darkness)")

        let formatter = SenseRange.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(senseRange)
        #expect(formatted == "Darkvision 300 ft. (including magical darkness)")

        let attributed = formatter.attributed.format(senseRange)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.senseRange == senseRange)

        let range = try #require(attributed.range(of: "Darkvision"))
        #expect(attributed[range].sense == .darkvision)
    }

    @Test
    func `sense() formats special`() {
        let senseRange = SenseRange.special("can smell custard")

        let formatter = SenseRange.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(senseRange)
        #expect(formatted == "can smell custard")

        let attributed = formatter.attributed.format(senseRange)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.senseRange == senseRange)
    }
}

struct SenseRangeInitTests {
    @Test(arguments: Sense.allCases.filter { $0 != .superiorDarkvision })
    func `init(string:) parses sense with range`(sense: Sense) {
        let senseRange = SenseRange(string: "\(sense.rawValue) 60 ft.")
        #expect(senseRange == .sense(sense, range: 60))
    }

    @Test(arguments: Sense.allCases.filter { $0 != .superiorDarkvision })
    func `init(string:) parses capitalized sense`(sense: Sense) {
        let senseRange = SenseRange(string: "\(sense.rawValue.capitalized) 60 ft.")
        #expect(senseRange == .sense(sense, range: 60))
    }

    @Test
    func `init(string:) parses sense without whitespace`() {
        let senseRange = SenseRange(string: "blindsight 60ft.")
        #expect(senseRange == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses sense with capitalized unit`() {
        let senseRange = SenseRange(string: "Blindsight 60 Ft.")
        #expect(senseRange == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses sense with verbose unit`() {
        let senseRange = SenseRange(string: "blindsight 60 feet")
        #expect(senseRange == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses sense without unit`() {
        let senseRange = SenseRange(string: "blindsight 60")
        #expect(senseRange == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses additional text after sense as note`() {
        let senseRange = SenseRange(string: "blindsight 120 ft. (blind beyond this radius)")
        #expect(senseRange == .sense(.blindsight, range: 120, note: "(blind beyond this radius)"))
    }

    @Test
    func `init(string:) parses unknown sense with range`() {
        let senseRange = SenseRange(string: "SpideySense 60 ft.")
        #expect(senseRange == .sense(Sense(rawValue: "SpideySense"), range: 60))
    }

    @Test
    func `init(string:) parses known sense in any case`() {
        let senseRange = SenseRange(string: "Darkvision 60 ft.")
        #expect(senseRange == .sense(.darkvision, range: 60))
    }

    @Test
    func `init(string:) parses unknown text as special`() {
        let senseRange = SenseRange(string: "can smell custard")
        #expect(senseRange == .special("can smell custard"))
    }

    @Test
    func `init(string:) parses range too large for Int as special`() {
        let senseRange = SenseRange(string: "darkvision 99999999999999999999 ft.")
        #expect(senseRange == .special("darkvision 99999999999999999999 ft."))
    }
}

struct SenseRangeListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `senses() returns sorted list of capitalized names`() throws {
        let senseRange: [SenseRange] = [
            .sense(.darkvision, range: 300, note: "(including magical darkness)"),
            .sense(.blindsight, range: 60),
        ]

        let formatter: SenseRange.ListFormatStyle<[SenseRange]> = .senseRanges().locale(Self.locale)
        let formatted = formatter.format(senseRange)
        #expect(formatted == "Blindsight 60 ft., Darkvision 300 ft. (including magical darkness)")

        let attributed = formatter.attributed.format(senseRange)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "Blindsight"))
        #expect(attributed[range].senseRange == senseRange[1])
        #expect(attributed[range].sense == .blindsight)

        range = try #require(attributed.range(of: "Darkvision"))
        #expect(attributed[range].senseRange == senseRange[0])
        #expect(attributed[range].sense == .darkvision)
    }

    @Test
    func `senses(case:) returns sorted list of lowercased names`() throws {
        let senseRange: [SenseRange] = [
            .sense(.darkvision, range: 300, note: "(including magical darkness)"),
            .sense(.blindsight, range: 60),
        ]

        let formatter: SenseRange.ListFormatStyle<[SenseRange]> = .senseRanges(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(senseRange)
        #expect(formatted == "blindsight 60 ft., darkvision 300 ft. (including magical darkness)")

        let attributed = formatter.attributed.format(senseRange)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "blindsight"))
        #expect(attributed[range].senseRange == senseRange[1])
        #expect(attributed[range].sense == .blindsight)

        range = try #require(attributed.range(of: "darkvision"))
        #expect(attributed[range].senseRange == senseRange[0])
        #expect(attributed[range].sense == .darkvision)
    }
}

struct SenseRangeStringTests {
    @Test
    func `string returns string and range`() {
        let senseRange = SenseRange.sense(.blindsight, range: 60)
        #expect(senseRange.string == "blindsight 60 ft.")
    }

    @Test
    func `string returns note`() {
        let senseRange = SenseRange.sense(.blindsight, range: 60, note: "(blind beyond this radius)")
        #expect(senseRange.string == "blindsight 60 ft. (blind beyond this radius)")
    }

    @Test
    func `string returns special`() {
        let senseRange = SenseRange.special("can smell custard")
        #expect(senseRange.string == "can smell custard")
    }

    @Test
    func `string returns unknown sense and range`() {
        let senseRange = SenseRange.sense(Sense(rawValue: "SpideySense"), range: 60)
        #expect(senseRange.string == "SpideySense 60 ft.")
    }
}
