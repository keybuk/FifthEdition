//
//  Creature+SidekickTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureSidekickFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `sidekick() formats level as ordinal`() {
        let sidekick = Creature.Sidekick(level: 7)

        let formatter = Creature.Sidekick.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "7th-Level")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)
        #expect(attributed.creature.sidekickLevel == 7)
    }

    @Test
    func `sidekick(case:) formats lowercased level`() {
        let sidekick = Creature.Sidekick(level: 7)

        let formatter = Creature.Sidekick.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "7th-level")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)
        #expect(attributed.creature.sidekickLevel == 7)
    }

    @Test(arguments: SidekickType.allCases)
    func `sidekick() formats capitalized sidekick type`(sidekickType: SidekickType) {
        let sidekick = Creature.Sidekick(type: sidekickType)

        let formatter = Creature.Sidekick.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == sidekickType.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)
        #expect(attributed.sidekickType == sidekickType)
    }

    @Test(arguments: SidekickType.allCases)
    func `sidekick(case:) formats lowercased sidekick type`(sidekickType: SidekickType) {
        let sidekick = Creature.Sidekick(type: sidekickType)

        let formatter = Creature.Sidekick.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == sidekickType.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)
        #expect(attributed.sidekickType == sidekickType)
    }

    @Test
    func `sidekick() formats capitalized ordinal level and sidekick type`() throws {
        let sidekick = Creature.Sidekick(level: 7,
                                         type: .spellcaster)

        let formatter = Creature.Sidekick.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "7th-Level Spellcaster")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)

        var range = try #require(attributed.range(of: "7th-Level"))
        #expect(attributed[range].creature.sidekickLevel == 7)

        range = try #require(attributed.range(of: "Spellcaster"))
        #expect(attributed[range].sidekickType == .spellcaster)
    }

    @Test
    func `sidekick(case:) formats lowercased ordinal level and sidekick type`() throws {
        let sidekick = Creature.Sidekick(level: 7,
                                         type: .spellcaster)

        let formatter = Creature.Sidekick.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "7th-level spellcaster")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)

        var range = try #require(attributed.range(of: "7th-level"))
        #expect(attributed[range].creature.sidekickLevel == 7)

        range = try #require(attributed.range(of: "spellcaster"))
        #expect(attributed[range].sidekickType == .spellcaster)
    }

    @Test
    func `sidekick() formats sidekick type and tags`() throws {
        let sidekick = Creature.Sidekick(type: .spellcaster, tags: ["wizard"])

        let formatter = Creature.Sidekick.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "Spellcaster (Wizard)")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)

        var range = try #require(attributed.range(of: "Spellcaster"))
        #expect(attributed[range].sidekickType == .spellcaster)

        range = try #require(attributed.range(of: "Wizard"))
        #expect(attributed[range].tag == sidekick.tags.first)
    }

    @Test
    func `sidekick(case:) formats lowercased sidekick type and tags`() throws {
        let sidekick = Creature.Sidekick(type: .spellcaster, tags: ["wizard"])

        let formatter = Creature.Sidekick.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "spellcaster (wizard)")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)

        var range = try #require(attributed.range(of: "spellcaster"))
        #expect(attributed[range].sidekickType == .spellcaster)

        range = try #require(attributed.range(of: "wizard"))
        #expect(attributed[range].tag == sidekick.tags.first)
    }

    @Test
    func `sidekick() formats only level if hidden`() {
        let sidekick = Creature.Sidekick(level: 7,
                                         type: .spellcaster,
                                         tags: ["wizard"],
                                         isHidden: true)

        let formatter = Creature.Sidekick.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "7th-Level")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creature.sidekick == sidekick)
        #expect(attributed.creature.sidekickLevel == 7)
    }

    @Test
    func `sidekick() formats empty string if no level and hidden`() {
        let sidekick = Creature.Sidekick(type: .spellcaster,
                                         tags: ["wizard"],
                                         isHidden: true)

        let formatter = Creature.Sidekick.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(sidekick)
        #expect(formatted == "")

        let attributed = formatter.attributed.format(sidekick)
        #expect(String(attributed.characters) == formatted)
    }
}
