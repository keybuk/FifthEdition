//
//  Entry+AbilityFormula+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryAbilityFormulaCodableTests {
    @Test
    func `Ability formula entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "abilityDc",
                    "name": "Spell",
                    "attributes": ["int"]
                },
                {
                    "type": "abilityAttackMod",
                    "name": "Spell",
                    "attributes": ["spellcasting"]
                }
            ]
            """,
            value: [
                Entry.abilityDc(.init(name: "Spell", attributes: [.intelligence])),
                Entry.abilityAttackMod(.init(name: "Spell", attributes: [.spellcasting])),
            ],
        )
    }

    @Test(arguments: [
        (.strength, "str"),
        (.dexterity, "dex"),
        (.constitution, "con"),
        (.intelligence, "int"),
        (.wisdom, "wis"),
        (.charisma, "cha"),
        (.spellcasting, "spellcasting"),
        (.init(rawValue: "your Leadership modifier"), "your Leadership modifier"),
    ] as [(Entry.AbilityFormula.Attribute, String)])
    func `Attribute`(attribute: Entry.AbilityFormula.Attribute, rawValue: String) throws {
        try testCodable(
            json: """
            "\(rawValue)"
            """,
            value: attribute,
        )
    }
}
