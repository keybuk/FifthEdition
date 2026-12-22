//
//  Entry+Item+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryItemChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Item(name: "wolf", entry: "wolf", entries: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.Item(name: "wolf", entry: "dog", entries: ["dog"]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Item(name: "wolf", entry: "wolf", entries: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Item(
                name: "dog",
                entry: "wolf",
                entries: ["wolf"],
            ))
    }
}
