//
//  Entry+Attack+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryAttackChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Attack(name: "wolf", attackType: .melee, attackEntries: ["wolf"], hitEntries: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.Attack(
            name: "wolf",
            attackType: .melee,
            attackEntries: ["dog"],
            hitEntries: ["dog"],
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Attack(name: "wolf", attackType: .melee, attackEntries: ["wolf"], hitEntries: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Attack(
                name: "dog",
                attackType: .melee,
                attackEntries: ["wolf"],
                hitEntries: ["wolf"],
            ))
    }
}
