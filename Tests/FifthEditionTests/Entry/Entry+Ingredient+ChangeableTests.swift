//
//  Entry+Ingredient+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryIngredientChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Ingredient(name: "wolf", entry: "wolf")
        #expect(try value.applying(Self.change) == Entry.Ingredient(name: "wolf", entry: "dog"))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Ingredient(name: "wolf", entry: "wolf")
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Ingredient(
                name: "dog",
                entry: "wolf",
            ))
    }
}
