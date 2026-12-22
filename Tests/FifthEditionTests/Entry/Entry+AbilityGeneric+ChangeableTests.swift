//
//  Entry+AbilityGeneric+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryAbilityGenericChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.AbilityGeneric(name: "wolf", entry: "The wolf howls.")
        #expect(try value.applying(Self.change) == Entry.AbilityGeneric(name: "wolf", entry: "The dog howls."))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.AbilityGeneric(name: "wolf", entry: "The wolf howls.")
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .AbilityGeneric(
                name: "dog",
                entry: "The wolf howls.",
            ))
    }
}
