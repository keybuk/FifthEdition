//
//  Entry+RefSubclassFeature+PrintedEntryTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct EntryRefSubclassFeaturePrintedEntryTests {
    @Test
    func `printedEntry(for:) is feature without its level`() {
        let reference = Entry.RefSubclassFeature("Careful Spell|Barbarian|XPHB|Berserker|XPHB|2")
        let feature = SubclassFeature(
            name: "Careful Spell",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 2,
            entries: ["Some creatures are spared."],
        )
        #expect(
            reference.printedEntry(for: feature)
                == .entries(.init(name: "Careful Spell", entries: ["Some creatures are spared."])),
        )
    }
}
