//
//  Creature+Variant+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureVariantChangeableTests {
    @Test
    func `Change reaches the entry of the variant`() throws {
        let variant = Creature.Variant(
            .variant(Entry.Entries(name: "Ambusher", entries: ["The goblin has {@hit 4} to hit."])),
            version: Creature.Variant.Version(adds: .variant(to: .trait)),
        )
        let changed = try variant.applying(.addToHit(2))
        #expect(changed.entries == ["The goblin has {@hit 6} to hit."])
        #expect(changed.version == variant.version)
    }
}
