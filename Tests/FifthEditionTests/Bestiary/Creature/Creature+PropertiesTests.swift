//
//  Creature+PropertiesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import Testing
@testable import FifthEdition

struct CreatureUidTests {
    @Test
    func uid() {
        let creature = Creature(
            name: "Blink Dog",
            source: "XMM",
        )
        #expect(creature.uid == UID("Blink Dog", source: "XMM"))
        #expect(creature.uid == "blink dog|xmm")
    }
}
