//
//  Entry+AbilityFormula+Attribute+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryAbilityFormulaAttributeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Entry.AbilityFormula.Attribute.strength, "Strength"),
        (.dexterity, "Dexterity"),
        (.constitution, "Constitution"),
        (.intelligence, "Intelligence"),
        (.wisdom, "Wisdom"),
        (.charisma, "Charisma"),
        (.spellcasting, "spellcasting ability"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ])
    func `formulaAttribute formats an attribute`(attribute: Entry.AbilityFormula.Attribute, expected: String) {
        let formatter = Entry.AbilityFormula.Attribute.FormatStyle.formulaAttribute().locale(Self.locale)
        let formatted = formatter.format(attribute)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(attribute)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == attribute.ability)
    }

    @Test(arguments: [
        (Entry.AbilityFormula.Attribute.charisma, "charisma"),
        (.spellcasting, "spellcasting ability"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ])
    func `abilityStyle changes only the abilities`(attribute: Entry.AbilityFormula.Attribute, expected: String) {
        let formatted = attribute
            .formatted(.formulaAttribute(abilityStyle: .ability(case: .lowercased)).locale(Self.locale))
        #expect(formatted == expected)
    }
}
