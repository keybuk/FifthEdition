//
//  Fluff+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffPrintedEntriesTests {
    /// Creature that the lore is displayed with.
    static let creature = Creature(name: "Ravnos Demon", source: "MM")

    @Test(arguments: ["Ravnos Demon", "ravnos demons", "Demons", "Ravnos Demons of the Abyss"])
    func `Name of the content is dropped from the first entry`(name: String) {
        let fluff = Fluff<Creature>(
            name: "Ravnos Demon",
            source: "MM",
            entries: [.section(.init(name: name, entries: ["It is hungry."])), "It is always hungry."],
        )
        #expect(fluff.printedEntries(for: Self.creature) == [
            .section(.init(entries: ["It is hungry."])),
            "It is always hungry.",
        ])
    }

    @Test
    func `Name is dropped from entries as well as a section`() {
        let fluff = Fluff<Creature>(
            name: "Ravnos Demon",
            source: "MM",
            entries: [.entries(.init(name: "Ravnos Demon", entries: ["It is hungry."]))],
        )
        #expect(fluff.printedEntries(for: Self.creature) == [.entries(.init(entries: ["It is hungry."]))])
    }

    @Test(arguments: [
        [.section(.init(name: "Diet", entries: ["It is hungry."]))],
        [.section(.init(entries: ["It is hungry."]))],
        [.inset(.init(name: "Ravnos Demon", entries: ["It is hungry."]))],
        ["It is hungry.", .section(.init(name: "Ravnos Demon", entries: ["It is always hungry."]))],
        [],
    ] as [[Entry]])
    func `Other entries are left as they are`(entries: [Entry]) {
        let fluff = Fluff<Creature>(name: "Ravnos Demon", source: "MM", entries: entries)
        #expect(fluff.printedEntries(for: Self.creature) == entries)
    }

    @Test
    func `Name that is preserved is kept`() {
        let entries: [Entry] = [.section(.init(name: "Ravnos Demon", entries: ["It is hungry."]))]
        let fluff = Fluff<Creature>(name: "Ravnos Demon", source: "MM", entries: entries, preservesName: true)
        #expect(fluff.printedEntries(for: Self.creature) == entries)
    }
}
