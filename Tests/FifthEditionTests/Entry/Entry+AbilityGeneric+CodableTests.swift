//
//  Entry+AbilityGeneric+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryAbilityGenericCodableTests {
    @Test
    func `Ability generic entry`() throws {
        try testCodable(
            json: """
            {
                "type": "abilityGeneric",
                "name": "Ki",
                "entry": "8 + your proficiency bonus + your Wisdom modifier",
                "attributes": ["wis"]
            }
            """,
            value: Entry.abilityGeneric(.init(
                name: "Ki",
                entry: "8 + your proficiency bonus + your Wisdom modifier",
                attributes: [.wisdom],
            )),
        )
    }
}
