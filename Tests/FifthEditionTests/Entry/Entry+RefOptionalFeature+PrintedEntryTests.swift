//
//  Entry+RefOptionalFeature+PrintedEntryTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryRefOptionalFeaturePrintedEntryTests {
    static let locale = Locale(identifier: "en_US")

    static let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "XPHB",
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: ["The target has disadvantage."],
    )

    @Test(arguments: [nil, .init(prerequisite: false, consumes: false)] as [Entry.RefOptionalFeature.Preserve?])
    func `printedEntry(for:) is optional feature`(preserve: Entry.RefOptionalFeature.Preserve?) {
        let reference = Entry.RefOptionalFeature("Heightened Spell|XPHB", preserve: preserve)
        #expect(
            reference.printedEntry(for: Self.feature, locale: Self.locale)
                == .entries(.init(name: "Heightened Spell", entries: ["The target has disadvantage."])),
        )
    }

    @Test
    func `printedEntry(for:) has name of reference`() {
        let reference = Entry.RefOptionalFeature("Heightened Spell|XPHB", name: "Heightened Spell (2 Points)")
        #expect(
            reference.printedEntry(for: Self.feature, locale: Self.locale)
                == .entries(.init(name: "Heightened Spell (2 Points)", entries: ["The target has disadvantage."])),
        )
    }

    @Test
    func `printedEntry(for:) has preserved prerequisites and cost`() {
        let reference = Entry.RefOptionalFeature(
            "Heightened Spell|XPHB",
            preserve: .init(prerequisite: true, consumes: true),
        )
        #expect(
            reference.printedEntry(for: Self.feature, locale: Self.locale)
                == .entries(.init(name: "Heightened Spell", entries: [
                    "{@i Prerequisite: Level 2+}",
                    "{@i Cost: 2 Sorcery Points}",
                    "The target has disadvantage.",
                ])),
        )
    }
}
