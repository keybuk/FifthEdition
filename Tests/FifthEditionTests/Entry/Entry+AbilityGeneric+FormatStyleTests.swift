//
//  Entry+AbilityGeneric+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryAbilityGenericFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let formulas: [(Entry.AbilityGeneric, String)] = [
        (
            .init(entry: "10 + all modifiers that normally apply to the check"),
            "10 + all modifiers that normally apply to the check",
        ),
        (.init(name: "Miles per hour", entry: "Speed ÷ 10"), "Miles per hour = Speed ÷ 10"),
        (.init(entry: "10 +", attributes: [.dexterity]), "10 + Dexterity modifier"),
        (
            .init(name: "Initiative", entry: "10 +", attributes: [.dexterity, .strength]),
            "Initiative = 10 + Dexterity or Strength modifier (your choice)",
        ),
    ]

    @Test(arguments: formulas)
    func `abilityGeneric formats a formula`(formula: Entry.AbilityGeneric, expected: String) {
        let formatter = Entry.AbilityGeneric.FormatStyle.abilityGeneric.locale(Self.locale)
        let formatted = formatter.format(formula)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(formula)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityGeneric == formula)
    }

    @Test
    func `abilityStyle formats the abilities`() {
        let formatted = Entry.AbilityGeneric(entry: "10 +", attributes: [.dexterity])
            .formatted(.abilityGeneric(abilityStyle: .ability(case: .lowercased)).locale(Self.locale))
        #expect(formatted == "10 + dexterity modifier")
    }

    @Test
    func `markup is parsed`() throws {
        let formula = Entry.AbilityGeneric(
            name: "Passive {@skill Perception|XPHB}",
            entry: "10 + Wisdom ({@skill Perception|XPHB}) check modifier",
        )
        let attributed = formula.formatted(.abilityGeneric.attributed.locale(Self.locale))
        #expect(String(attributed.characters) == "Passive Perception = 10 + Wisdom (Perception) check modifier")

        let range = try #require(attributed.range(of: "Perception", options: .backwards))
        #expect(attributed[range].reference == .content(.skill, name: "Perception", source: "XPHB"))
    }

    @Test
    func `name is bold`() throws {
        let attributed = Entry.AbilityGeneric(name: "Miles per hour", entry: "Speed ÷ 10")
            .formatted(.abilityGeneric.attributed.locale(Self.locale))
        let name = try #require(attributed.range(of: "Miles per hour"))
        #expect(attributed[name].inlinePresentationIntent == .stronglyEmphasized)
        #expect(attributed[name.upperBound...].runs.allSatisfy { $0.inlinePresentationIntent == nil })
    }

    @Test
    func `attributes have the ability attribute`() throws {
        let attributed = Entry.AbilityGeneric(entry: "10 +", attributes: [.dexterity])
            .formatted(.abilityGeneric.attributed.locale(Self.locale))
        let range = try #require(attributed.range(of: "Dexterity"))
        #expect(attributed[range].ability == .dexterity)
    }
}
