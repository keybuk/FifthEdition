//
//  Entry+AbilityFormula+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryAbilityFormulaFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let formula = Entry.AbilityFormula(name: "Spell", attributes: [.charisma])

    static let styles: [(Entry.AbilityFormula.FormatStyle, String)] = [
        (.abilityDc(), "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"),
        (.abilityDc(case: .lowercased), "Spell save DC = 8 + Charisma modifier + proficiency bonus"),
        (.abilityDc(order: .proficiencyFirst), "Spell save DC = 8 + Proficiency Bonus + Charisma modifier"),
        (.abilityDc(possessive: .shown), "Spell save DC = 8 + your Charisma modifier + your Proficiency Bonus"),
        (
            .abilityDc(case: .lowercased, order: .proficiencyFirst, possessive: .shown),
            "Spell save DC = 8 + your proficiency bonus + your Charisma modifier",
        ),
        (.abilityAttackMod(), "Spell attack modifier = Charisma modifier + Proficiency Bonus"),
        (
            .abilityAttackMod(case: .lowercased, order: .proficiencyFirst, possessive: .shown),
            "Spell attack modifier = your proficiency bonus + your Charisma modifier",
        ),
    ]

    @Test(arguments: styles)
    func `style formats a formula`(style: Entry.AbilityFormula.FormatStyle, expected: String) {
        let formatter = style.locale(Self.locale)
        let formatted = formatter.format(Self.formula)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(Self.formula)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityFormula == Self.formula)
    }

    @Test(arguments: [
        ([Entry.AbilityFormula.Attribute.spellcasting], "spellcasting ability modifier"),
        ([.strength, .dexterity], "Strength or Dexterity modifier (your choice)"),
        ([.strength, .dexterity, .wisdom], "Strength, Dexterity, or Wisdom modifier (your choice)"),
        ([.init(rawValue: "SpideySense")], "SpideySense modifier"),
    ])
    func `attributes are listed`(attributes: [Entry.AbilityFormula.Attribute], expected: String) {
        let formatted = Entry.AbilityFormula(name: "Maneuver", attributes: attributes)
            .formatted(.abilityDc().locale(Self.locale))
        #expect(formatted == "Maneuver save DC = 8 + \(expected) + Proficiency Bonus")
    }

    @Test
    func `attributeStyle formats the attributes`() {
        let formatted = Self.formula.formatted(
            .abilityDc(attributeStyle: .formulaAttribute(abilityStyle: .ability(width: .short))).locale(Self.locale),
        )
        #expect(formatted == "Spell save DC = 8 + Cha modifier + Proficiency Bonus")
    }

    @Test(arguments: [
        (Entry.AbilityFormula.FormatStyle.abilityDc(), "Save DC = 8 + Wisdom modifier + Proficiency Bonus"),
        (.abilityAttackMod(), "Attack modifier = Wisdom modifier + Proficiency Bonus"),
    ])
    func `name may be missing`(style: Entry.AbilityFormula.FormatStyle, expected: String) {
        let formatted = Entry.AbilityFormula(attributes: [.wisdom]).formatted(style.locale(Self.locale))
        #expect(formatted == expected)
    }

    @Test(arguments: ["Ki", "{@filter Ki|optionalfeatures}"])
    func `heading is bold`(name: String) throws {
        let attributed = Entry.AbilityFormula(name: name, attributes: [.wisdom])
            .formatted(.abilityDc().attributed.locale(Self.locale))
        #expect(String(attributed.characters) == "Ki save DC = 8 + Wisdom modifier + Proficiency Bonus")

        let heading = try #require(attributed.range(of: "Ki save DC"))
        #expect(attributed[heading].inlinePresentationIntent == .stronglyEmphasized)
        #expect(attributed[heading.upperBound...].runs.allSatisfy { $0.inlinePresentationIntent == nil })
    }

    @Test
    func `attributes have the ability attribute`() throws {
        let attributed = Self.formula.formatted(.abilityDc().attributed.locale(Self.locale))
        let range = try #require(attributed.range(of: "Charisma"))
        #expect(attributed[range].ability == .charisma)
    }
}
