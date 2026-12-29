//
//  ClassFeature+PrintedEntryTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ClassFeaturePrintedEntryTests {
    static let locale = Locale(identifier: "en_US")

    static let feature = ClassFeature(
        name: "Rage",
        source: "XPHB",
        characterClass: "Barbarian|XPHB",
        level: 1,
        entries: ["You are angry."],
    )

    @Test
    func `printedName(edition:) gives level in modern edition`() {
        #expect(Self.feature.printedName(edition: .modern, locale: Self.locale) == "Level 1: Rage")
        #expect(Self.feature.printedName(edition: .legacy, locale: Self.locale) == "Rage")
    }

    @Test
    func `printedEntry(edition:) is block with name`() {
        #expect(
            Self.feature.printedEntry(edition: .modern, locale: Self.locale)
                == .entries(.init(name: "Level 1: Rage", entries: ["You are angry."])),
        )
        #expect(
            Self.feature.printedEntry(edition: .legacy, locale: Self.locale)
                == .entries(.init(name: "Rage", entries: ["You are angry."])),
        )
    }

    @Test
    func `printedEntry(edition:) depends on form`() {
        var feature = Self.feature
        feature.form = .inset
        #expect(
            feature.printedEntry(edition: .legacy, locale: Self.locale)
                == .inset(.init(name: "Rage", entries: ["You are angry."])),
        )

        feature.form = .item
        #expect(
            feature.printedEntry(edition: .legacy, locale: Self.locale)
                == .item(.init(name: "Rage", entries: ["You are angry."])),
        )
    }
}
