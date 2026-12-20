//
//  Spell+ComponentTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellComponentComparableTests {
    static let ordered: [Spell.Component] = [
        .verbal,
        .somatic,
        .material("a bit of fleece"),
        .material("a pinch of sulfur"),
        .royalty,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Spell.Component) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Spell.Component),
        rhs: (offset: Int, element: Spell.Component),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Spell.Component) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}

struct SpellComponentFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Spell.Component.verbal, "V"),
        (Spell.Component.somatic, "S"),
        (Spell.Component.material(""), "M"),
        (Spell.Component.material("a tiny ball of bat guano and sulfur"), "M (a tiny ball of bat guano and sulfur)"),
        (Spell.Component.material(.init("a diamond worth 300+ GP", cost: 30000, consumed: .always)),
         "M (a diamond worth 300+ GP)"),
        (Spell.Component.royalty, "R"),
    ])
    func `spellComponent formats component`(component: Spell.Component, expected: String) {
        let formatter = Spell.Component.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(component)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(component)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellComponent == component)
    }

    @Test
    func `spellComponent formats markup in material component`() {
        let component = Spell.Component.material("a {@item dagger|XPHB}")
        let formatter = Spell.Component.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(component)
        #expect(formatted == "M (a dagger)")
    }

    @Test
    func `spellComponent returns format style`() {
        #expect(Spell.Component.verbal.formatted(.spellComponent.locale(Self.locale)) == "V")
    }
}

struct SpellComponentListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `spellComponents() formats components in order`() throws {
        let components: Set<Spell.Component> = [.material("a pinch of salt"), .somatic, .verbal]
        let formatter = Spell.Component.ListFormatStyle<Set<Spell.Component>>().locale(Self.locale)
        let formatted = formatter.format(components)
        #expect(formatted == "V, S, M (a pinch of salt)")

        let attributed = formatter.attributed.format(components)
        #expect(String(attributed.characters) == formatted)

        let range = try #require(attributed.range(of: "S"))
        #expect(attributed[range].spellComponent == .somatic)
    }

    @Test
    func `spellComponents() formats single component`() {
        let components: [Spell.Component] = [.verbal]
        let formatter = Spell.Component.ListFormatStyle<[Spell.Component]>().locale(Self.locale)
        #expect(formatter.format(components) == "V")
    }

    @Test
    func `spellComponents() returns format style`() {
        let components: Set<Spell.Component> = [.somatic, .verbal]
        #expect(components.formatted(.spellComponents().locale(Self.locale)) == "V, S")
    }
}

struct SpellComponentMaterialCodableTests {
    @Test
    func `Material component without a description`() throws {
        try testCodable(
            json: """
            true
            """,
            value: Spell.Component.Material(""),
        )
    }

    @Test
    func `Material component that is false`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spell.Component.Material.self, from: Data("""
            false
            """.utf8))
        }
    }

    @Test
    func `Material component text`() throws {
        try testCodable(
            json: """
            "a bit of fleece"
            """,
            value: Spell.Component.Material("a bit of fleece"),
        )
    }

    @Test
    func `Material component with cost`() throws {
        try testCodable(
            json: """
            {
                "text": "gold dust worth 25+ GP, which the spell consumes",
                "cost": 2500,
                "consume": true
            }
            """,
            value: Spell.Component.Material(
                "gold dust worth 25+ GP, which the spell consumes",
                cost: 2500,
                consumed: .always,
            ),
        )
    }

    @Test
    func `Material component optionally consumed`() throws {
        try testCodable(
            json: """
            {
                "text": "a diamond worth 300+ GP",
                "consume": "optional"
            }
            """,
            value: Spell.Component.Material("a diamond worth 300+ GP", consumed: .optionally),
        )
    }

    @Test
    func `Material component explicitly not consumed`() throws {
        let value = try JSONDecoder().decode(Spell.Component.Material.self, from: Data("""
        {
            "text": "a diamond worth 300+ GP",
            "cost": 30000,
            "consume": false
        }
        """.utf8))
        #expect(value == Spell.Component.Material("a diamond worth 300+ GP", cost: 30000))
    }

    @Test
    func `Unknown consume value`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spell.Component.Material.self, from: Data("""
            {
                "text": "a diamond worth 300+ GP",
                "consume": "sometimes"
            }
            """.utf8))
        }
    }
}

struct SpellComponentMaterialComparableTests {
    static let ordered: [Spell.Component.Material] = [
        "a bit of fleece",
        .init("a diamond", cost: 30000),
        .init("a diamond", cost: 30000, consumed: .optionally),
        .init("a diamond", cost: 30000, consumed: .always),
        .init("a diamond", cost: 50000),
        "a pinch of sulfur",
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Spell.Component.Material) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Spell.Component.Material),
        rhs: (offset: Int, element: Spell.Component.Material),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Spell.Component.Material) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}

struct SpellComponentMaterialInitTests {
    @Test
    func `init(stringLiteral:) sets text`() {
        let material: Spell.Component.Material = "a bit of fleece"
        #expect(material == Spell.Component.Material("a bit of fleece"))
    }
}
