//
//  Creature+Trait+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureTraitChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Creature.Trait("wolf", entries: ["The wolf bites."])
        #expect(try value.applying(Self.change) == Creature.Trait("wolf", entries: ["The dog bites."]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Creature.Trait("wolf", entries: ["The wolf bites."])
        #expect(try value.applying(.replace(Replacement("wolf", replacement: "dog"), in: [.name])) ==
            Creature.Trait("dog", entries: ["The wolf bites."]))
    }
}
