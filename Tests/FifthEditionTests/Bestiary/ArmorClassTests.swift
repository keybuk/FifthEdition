//
//  ArmorClassTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ArmorClassCodableTests {
    @Test
    func `Armor class encodes as array`() throws {
        try testCodable(
            json: """
            [
                15
            ]
            """,
            value: [
                ArmorClass.ac(15),
            ],
        )
    }

    @Test
    func `Armor class encodes from`() throws {
        try testCodable(
            json: """
            [
                {
                    "ac": 16,
                    "from": [
                        "natural armor"
                    ]
                }
            ]
            """,
            value: [
                ArmorClass.ac(16, from: ["natural armor"]),
            ],
        )
    }

    @Test
    func `Armor class encodes condition`() throws {
        try testCodable(
            json: """
            [
                13,
                {
                    "ac": 17,
                    "condition": "with mage armor",
                    "braces": true
                }
            ]
            """,
            value: [
                ArmorClass.ac(13),
                ArmorClass.ac(17,
                              condition: "with mage armor",
                              inParens: true),
            ],
        )
    }

    @Test
    func `Armor class encodes special`() throws {
        try testCodable(
            json: """
            [
                {
                    "special": "12 + your Intelligence modifier"
                }
            ]
            """,
            value: [
                ArmorClass.special("12 + your Intelligence modifier"),
            ],
        )
    }
}

struct ArmorClassComparableTests {
    @Test
    func `ac(:_) compare by value`() {
        #expect(ArmorClass.ac(11) < ArmorClass.ac(12))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(ArmorClass.special("a") < ArmorClass.special("b"))
    }

    @Test
    func `ac(:_) compares less than special(:_)`() {
        #expect(ArmorClass.ac(11) < ArmorClass.special("12"))
    }

    static let ordered: [ArmorClass] = [
        .ac(11),
        .ac(12),
        .ac(12, inParens: true),
        .ac(12, condition: "a"),
        .ac(12, condition: "b"),
        .ac(12, from: ["a"]),
        .ac(12, from: ["a"], condition: "a"),
        .ac(12, from: ["a", "b"]),
        .ac(12, from: ["b"]),
        .ac(13),
        .special("a"),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: ArmorClass) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: ArmorClass),
        rhs: (offset: Int, element: ArmorClass),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: ArmorClass) {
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

struct ArmorClassFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `armorClass() formats ac`() {
        let armorClass = ArmorClass.ac(11)

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats from in parens`() {
        let armorClass = ArmorClass.ac(11, from: ["natural armor"])

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 (natural armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats multiple from in list`() {
        let armorClass = ArmorClass.ac(11, from: ["natural armor", "leather armor"])

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 (natural armor, leather armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats condition in parens`() {
        let armorClass = ArmorClass.ac(11, condition: "with mage armor", inParens: true)

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "(11 with mage armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats condition without parens`() {
        let armorClass = ArmorClass.ac(11, condition: "plus 1 for each coven member")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 plus 1 for each coven member")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats markup in from and condition`() throws {
        let armorClass = ArmorClass.ac(15,
                                       from: ["{@item studded leather armor|PHB}"],
                                       condition: "with {@spell mage armor}")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "15 (studded leather armor) with mage armor")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)

        let itemRange = try #require(attributed.range(of: "studded leather armor"))
        #expect(attributed[itemRange].reference == .content(.item, name: "studded leather armor", source: "PHB"))

        let spellRange = try #require(attributed.range(of: "mage armor"))
        #expect(attributed[spellRange].reference == .content(.spell, name: "mage armor", source: nil))
    }

    @Test
    func `armorClass() formats from and condition`() {
        let armorClass = ArmorClass.ac(11, from: ["natural armor"], condition: "plus 1 for each coven member")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 (natural armor) plus 1 for each coven member")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats special`() {
        let armorClass = ArmorClass.special("11 + the spell's level")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 + the spell's level")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }
}

struct ArmorClassInitTests {
    @Test
    func `init(integerLiteral:) sets ac`() {
        let armorClass: ArmorClass = 14
        #expect(armorClass == .ac(14))
    }

    @Test
    func `init(stringLiteral:) sets special`() {
        let armorClass: ArmorClass = "11 + the spell's level"
        #expect(armorClass == .special("11 + the spell's level"))
    }
}

struct ArmorClassListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `armorClasses() formats list of armor class`() throws {
        let armorClass: [ArmorClass] = [
            .ac(11),
            .ac(12, condition: "in bear form"),
        ]

        let formatter: ArmorClass.ListFormatStyle<[ArmorClass]> = .armorClasses().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11, 12 in bear form")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "11"))
        #expect(attributed[range].armorClass == armorClass[0])

        range = try #require(attributed.range(of: "12 in bear form"))
        #expect(attributed[range].armorClass == armorClass[1])
    }

    @Test
    func `armorClasses() formats braces part without comma`() throws {
        let armorClass: [ArmorClass] = [
            .ac(12),
            .ac(14, condition: "with mage armor", inParens: true),
        ]

        let formatter: ArmorClass.ListFormatStyle<[ArmorClass]> = .armorClasses().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "12 (14 with mage armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "12"))
        #expect(attributed[range].armorClass == armorClass[0])

        range = try #require(attributed.range(of: "14 with mage armor"))
        #expect(attributed[range].armorClass == armorClass[1])
    }

    @Test
    func `armorClasses() formats consecutive braces joined`() throws {
        let armorClass: [ArmorClass] = [
            .ac(12, from: ["natural armor"]),
            .ac(14, condition: "with mage armor", inParens: true),
        ]

        let formatter: ArmorClass.ListFormatStyle<[ArmorClass]> = .armorClasses().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "12 (natural armor; 14 with mage armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "12"))
        #expect(attributed[range].armorClass == armorClass[0])

        range = try #require(attributed.range(of: "14 with mage armor"))
        #expect(attributed[range].armorClass == armorClass[1])
    }
}
