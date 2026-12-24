//
//  InfernalWarMachineTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct InfernalWarMachineTests {
    @Test
    func `armorClass is higher while a quick war machine moves`() {
        let warMachine = InfernalWarMachine(name: "Devil's Ride", source: "HB", abilities: [.dexterity: 18])
        #expect(warMachine.armorClass(isMoving: false) == 19)
        #expect(warMachine.armorClass(isMoving: true) == 23)
    }

    @Test
    func `armorClass is the one given`() {
        let warMachine = InfernalWarMachine(
            name: "Demon Grinder",
            source: "HB",
            armorClass: 20,
            abilities: [.dexterity: 18],
        )
        #expect(warMachine.armorClass(isMoving: false) == 20)
        #expect(warMachine.armorClass(isMoving: true) == 20)
    }
}
