//
//  Entry+Homebrew+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryHomebrewChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Homebrew(name: "wolf", entries: ["wolf"], movedTo: "wolf", oldEntries: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.Homebrew(
            name: "wolf",
            entries: ["dog"],
            movedTo: "dog",
            oldEntries: ["dog"],
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Homebrew(name: "wolf", entries: ["wolf"], movedTo: "wolf", oldEntries: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Homebrew(
                name: "dog",
                entries: ["wolf"],
                movedTo: "wolf",
                oldEntries: ["wolf"],
            ))
    }
}
