//
//  Creature+Action+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureActionChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Creature.Action("wolf", entries: ["The wolf bites."])
        #expect(try value.applying(Self.change) == Creature.Action("wolf", entries: ["The dog bites."]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Creature.Action("wolf", entries: ["The wolf bites."])
        #expect(try value.applying(.replace(Replacement("wolf", replacement: "dog"), in: [.name])) ==
            Creature.Action("dog", entries: ["The wolf bites."]))
    }
}
