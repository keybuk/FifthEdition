//
//  CopyVariablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct CopyVariablesTests {
    static let variables = CopyVariables(name: "Wolf",
                                         shortName: "the wolf",
                                         proficiencyBonus: 2,
                                         abilityModifiers: [.strength: 1, .dexterity: 2, .charisma: -2],
                                         weaponDiceMultiplier: 3)

    @Test(arguments: [
        ("name", "Wolf"),
        ("short_name", "the wolf"),
        ("title_short_name", "The wolf"),
        ("dc__cha", "8"),
        ("spell_dc__dex", "12"),
        ("to_hit__str", "+3"),
        ("to_hit__cha", "+0"),
        ("damage_mod__dex", " + 2"),
        ("damage_mod__cha", " - 2"),
        ("damage_mod__con", ""),
        ("damage_avg__2.5+str", "3"),
        ("damage_avg__size_mult*4.5+dex", "15"),
        ("size_mult", "3"),
        ("size_mult__2", "6"),
        ("size_mult__1.5", "4"),
    ])
    func `value(of:) returns the value of a variable`(variable: String, value: String) throws {
        #expect(try Self.variables.value(of: variable) == value)
    }

    @Test
    func `value(of:) returns nil for an unknown mode`() throws {
        #expect(try Self.variables.value(of: "spideysense__wis") == nil)
    }

    @Test(arguments: ["dc__luck", "to_hit", "damage_avg__2.5+luck", "damage_avg__2.5+"])
    func `value(of:) throws on an unknown ability or invalid arithmetic`(variable: String) {
        #expect(throws: CopyError.invalidVariable(variable)) {
            try Self.variables.value(of: variable)
        }
    }
}
