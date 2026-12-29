//
//  Entry+RefClassFeature+PrintedEntryTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct EntryRefClassFeaturePrintedEntryTests {
    @Test
    func `printedEntry(for:) is feature without its level`() {
        let reference = Entry.RefClassFeature("Careful Spell|Sorcerer|XPHB|2")
        let feature = ClassFeature(
            name: "Careful Spell",
            source: "XPHB",
            characterClass: "Sorcerer|XPHB",
            level: 2,
            entries: ["Some creatures are spared."],
        )
        #expect(
            reference.printedEntry(for: feature)
                == .entries(.init(name: "Careful Spell", entries: ["Some creatures are spared."])),
        )
    }
}
