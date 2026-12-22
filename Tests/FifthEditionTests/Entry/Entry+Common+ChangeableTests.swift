//
//  Entry+Common+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryCommonChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applyingToName(_:) changes the name when the change reaches it`() throws {
        let value = Entry.Entries(name: "wolf", entries: ["wolf"])
        #expect(try value
            .applyingToName(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry.Entries(
                name: "dog",
                entries: ["wolf"],
            ))
    }

    @Test
    func `applyingToName(_:) leaves the name when the change doesn't reach it`() throws {
        let value = Entry.Entries(name: "wolf", entries: ["wolf"])
        #expect(try value.applyingToName(Self.change) == Entry.Entries(name: "wolf", entries: ["wolf"]))
    }

    @Test
    func `applyingToName(_:) leaves a missing name missing`() throws {
        let value = Entry.Entries(entries: ["wolf"])
        #expect(try value
            .applyingToName(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Entries(entries: ["wolf"]))
    }
}
