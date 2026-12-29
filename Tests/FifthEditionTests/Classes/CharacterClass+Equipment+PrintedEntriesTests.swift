//
//  CharacterClass+Equipment+PrintedEntriesTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassEquipmentPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `printedEntries() of items is list between sentences`() {
        let equipment = CharacterClass.Equipment(
            isInAdditionToBackground: true,
            items: ["(a) a greataxe or (b) any martial melee weapon", "An explorer's pack"],
            goldAlternative: "{@dice 2d4 × 10}",
        )
        #expect(equipment.printedEntries(locale: Self.locale) == [
            "You start with the following equipment, in addition to the equipment granted by your background:",
            .list(.init(items: ["(a) a greataxe or (b) any martial melee weapon", "An explorer's pack"])),
            "Alternatively, you may start with {@dice 2d4 × 10} gp to buy your own equipment.",
        ])
    }

    @Test
    func `printedEntries() of items without background or gold`() {
        let equipment = CharacterClass.Equipment(items: ["A dagger"])
        #expect(equipment.printedEntries(locale: Self.locale) == [
            "You start with the following equipment:",
            .list(.init(items: ["A dagger"])),
        ])
    }

    @Test
    func `printedEntries() of description is description`() {
        let equipment = CharacterClass.Equipment(isInAdditionToBackground: true, entries: ["Choose A or B."])
        #expect(equipment.printedEntries(locale: Self.locale) == ["Choose A or B."])
    }
}
