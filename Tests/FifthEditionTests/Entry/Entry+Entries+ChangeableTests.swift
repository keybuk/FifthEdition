//
//  Entry+Entries+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryEntriesChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Entries(name: "wolf", entries: ["wolf", .entries(.init(name: "wolf", entries: ["wolf"]))])
        #expect(try value.applying(Self.change) == Entry.Entries(
            name: "wolf",
            entries: ["dog", .entries(.init(name: "dog", entries: ["dog"]))],
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Entries(name: "wolf", entries: ["wolf", .entries(.init(name: "wolf", entries: ["wolf"]))])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Entries(
                name: "dog",
                entries: ["wolf", .entries(.init(name: "wolf", entries: ["wolf"]))],
            ))
    }
}
