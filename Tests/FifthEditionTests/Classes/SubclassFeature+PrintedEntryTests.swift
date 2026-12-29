//
//  SubclassFeature+PrintedEntryTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassFeaturePrintedEntryTests {
    static let locale = Locale(identifier: "en_US")

    static let feature = SubclassFeature(
        name: "Frenzy",
        source: "XPHB",
        subclass: "Berserker|Barbarian|XPHB|XPHB",
        level: 3,
        entries: ["You are angry."],
    )

    @Test
    func `printedName(edition:) gives level in modern edition`() {
        #expect(Self.feature.printedName(edition: .modern, locale: Self.locale) == "Level 3: Frenzy")
        #expect(Self.feature.printedName(edition: .legacy, locale: Self.locale) == "Frenzy")
    }

    @Test
    func `printedEntry(edition:) is block with name`() {
        #expect(
            Self.feature.printedEntry(edition: .modern, locale: Self.locale)
                == .entries(.init(name: "Level 3: Frenzy", entries: ["You are angry."])),
        )
        #expect(
            Self.feature.printedEntry(edition: .legacy, locale: Self.locale)
                == .entries(.init(name: "Frenzy", entries: ["You are angry."])),
        )
    }

    @Test
    func `printedEntry(edition:) depends on form`() {
        var feature = Self.feature
        feature.form = .inset
        #expect(
            feature.printedEntry(edition: .legacy, locale: Self.locale)
                == .inset(.init(name: "Frenzy", entries: ["You are angry."])),
        )

        feature.form = .item
        #expect(
            feature.printedEntry(edition: .legacy, locale: Self.locale)
                == .item(.init(name: "Frenzy", entries: ["You are angry."])),
        )
    }
}
