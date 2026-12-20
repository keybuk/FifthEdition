//
//  DamageTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DamageCodableTests {
    @Test(arguments: Damage.allCases)
    func `Damage is encoded as rawValue`(damage: Damage) throws {
        try testCodable(
            json: """
            "\(damage.rawValue)"
            """,
            value: damage,
        )
    }

    @Test
    func `Unknown condition is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "custard"
            """,
            value: Damage(rawValue: "custard"),
        )
    }
}

struct DamageFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Damage.allCases)
    func `damage() formats capitalized name`(damage: Damage) {
        let formatter = Damage.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(damage)
        #expect(formatted == damage.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(damage)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.damage == damage)
    }

    @Test(arguments: Damage.allCases)
    func `damage(case:) formats lowercased name`(damage: Damage) {
        let formatter = Damage.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(damage)
        #expect(formatted == damage.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(damage)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.damage == damage)
    }

    @Test(arguments: Damage.FormatStyle.Case.allCases)
    func `damage(case:) formats unknown name as written`(case: Damage.FormatStyle.Case) {
        let damage = Damage(rawValue: "Custard")

        let formatter = Damage.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(damage)
        #expect(formatted == "Custard")

        let attributed = formatter.attributed.format(damage)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.damage == damage)
    }
}

struct DamageRawRepresentableTests {
    static let expectedValues: [(Damage, String)] = [
        (.acid, "acid"),
        (.bludgeoning, "bludgeoning"),
        (.cold, "cold"),
        (.fire, "fire"),
        (.force, "force"),
        (.lightning, "lightning"),
        (.necrotic, "necrotic"),
        (.piercing, "piercing"),
        (.poison, "poison"),
        (.psychic, "psychic"),
        (.radiant, "radiant"),
        (.slashing, "slashing"),
        (.thunder, "thunder"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(damage: Damage, rawValue: String) {
        #expect(Damage(rawValue: rawValue) == damage)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Damage(rawValue: "custard") == Damage(rawValue: "custard"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(damage: Damage, rawValue: String) {
        #expect(damage.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let damage = Damage(rawValue: "custard")
        #expect(damage.rawValue == "custard")
    }
}
