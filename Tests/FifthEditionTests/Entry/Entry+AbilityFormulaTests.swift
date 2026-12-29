//
//  Entry+AbilityFormulaTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct EntryAbilityFormulaAttributeTests {
    @Test(arguments: [
        (Entry.AbilityFormula.Attribute.strength, Ability.strength),
        (.dexterity, .dexterity),
        (.constitution, .constitution),
        (.intelligence, .intelligence),
        (.wisdom, .wisdom),
        (.charisma, .charisma),
    ])
    func `ability is the one of the attribute`(attribute: Entry.AbilityFormula.Attribute, expected: Ability) {
        #expect(attribute.ability == expected)
    }

    @Test(arguments: [Entry.AbilityFormula.Attribute.spellcasting, .init(rawValue: "SpideySense")])
    func `ability is nil for any other attribute`(attribute: Entry.AbilityFormula.Attribute) {
        #expect(attribute.ability == nil)
    }
}
