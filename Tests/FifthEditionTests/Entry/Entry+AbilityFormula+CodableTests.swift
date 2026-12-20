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
                Entry.abilityDc(.init(name: "Spell", attributes: ["int"])),
                Entry.abilityAttackMod(.init(name: "Spell", attributes: ["spellcasting"])),
            ],
        )
    }
}
