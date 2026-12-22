//
//  Creature+VariantTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureVariantTests {
    static let variant = Creature.Variant(.variant(Entry.Entries(
        name: "Yugoloth Summoning",
        source: "MM",
        entries: ["Some yugoloths can summon other yugoloths."],
    )))

    @Test
    func `Name is the name of the entry`() {
        #expect(Self.variant.name == "Yugoloth Summoning")
    }

    @Test
    func `Setting the name sets the name of the entry`() {
        var variant = Self.variant
        variant.name = "Yugoloth Calling"
        #expect(variant.entry == .variant(Entry.Entries(
            name: "Yugoloth Calling",
            source: "MM",
            entries: ["Some yugoloths can summon other yugoloths."],
        )))
    }

    @Test
    func `Entries are the entries of the entry`() {
        #expect(Self.variant.entries == ["Some yugoloths can summon other yugoloths."])
    }

    @Test
    func `Source is the source of the entry`() {
        #expect(Self.variant.source == "MM")
    }
}
