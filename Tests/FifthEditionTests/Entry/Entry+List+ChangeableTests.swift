//
//  Entry+List+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryListChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.List(name: "wolf", items: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.List(name: "wolf", items: ["dog"]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.List(name: "wolf", items: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .List(
                name: "dog",
                items: ["wolf"],
            ))
    }

    @Test
    func `applying(_:) changes the items of a change in the items`() throws {
        let value = Entry.List(name: "wolf", items: ["wolf"])
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.items])
        #expect(try value.applying(change) == Entry.List(name: "wolf", items: ["dog"]))
    }
}
