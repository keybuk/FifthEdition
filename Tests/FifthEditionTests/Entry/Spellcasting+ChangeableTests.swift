//
//  Spellcasting+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct SpellcastingChangeableTests {
    static let spellcasting = Spellcasting(
        "Spellcasting",
        headerEntries: ["The mage casts spells ({@dc 13})."],
        spells: [
            .will: [.always: ["{@spell light}"]],
            .daily: [.uses(1, each: true): ["{@spell fear}", "{@spell fly}"]],
            .spells: [.slots(level: 3...3, slots: 2): ["{@spell fly}", "{@spell slow}"]],
        ],
    )

    @Test
    func `applying(_:) adds spells to a list`() throws {
        let spellcasting = try Self.spellcasting.applying(.append([
            .will: [.always: ["{@spell darkness}"]],
            .daily: [.uses(3, each: true): ["{@spell blink}"]],
        ]))
        #expect(spellcasting.spells[.will] == [.always: ["{@spell light}", "{@spell darkness}"]])
        #expect(spellcasting.spells[.daily]?[.uses(3, each: true)] == ["{@spell blink}"])
    }

    @Test
    func `applying(_:) merges slot spells into their level in alphabetical order`() throws {
        let spellcasting = try Self.spellcasting.applying(.append([
            .spells: [.slots(level: 3...3, slots: 0): ["{@spell counterspell}"]],
        ]))
        #expect(spellcasting.spells[.spells] == [
            .slots(level: 3...3, slots: 2): ["{@spell counterspell}", "{@spell fly}", "{@spell slow}"],
        ])
    }

    @Test
    func `applying(_:) removes spells`() throws {
        let spellcasting = try Self.spellcasting.applying(.remove([
            .daily: [.uses(1, each: true): ["{@spell fear}"]],
            .spells: [.slots(level: 3...3, slots: 0): ["{@spell fly}"]],
        ]))
        #expect(spellcasting.spells[.daily] == [.uses(1, each: true): ["{@spell fly}"]])
        #expect(spellcasting.spells[.spells] == [.slots(level: 3...3, slots: 2): ["{@spell slow}"]])
    }

    @Test
    func `applying(_:) replaces spells in alphabetical order`() throws {
        let spellcasting = try Self.spellcasting.applying(.replace([
            .spells: [.slots(level: 3...3, slots: 0): [SpellReplacement("{@spell slow}", with: ["{@spell blink}"])]],
        ]))
        #expect(spellcasting.spells[.spells] == [.slots(level: 3...3, slots: 2): ["{@spell blink}", "{@spell fly}"]])
    }

    @Test
    func `applying(_:) throws when a spell to replace is missing`() {
        #expect(throws: CopyError.missingItem) {
            try Self.spellcasting.applying(.replace([
                .will: [.always: [SpellReplacement("{@spell fly}", with: ["{@spell blink}"])]],
            ]))
        }
    }

    @Test
    func `applying(_:) changes the text of the entry`() throws {
        let spellcasting = try Self.spellcasting.applying(.text(.addToDC(2)))
        #expect(spellcasting.headerEntries == ["The mage casts spells ({@dc 15})."])
        #expect(spellcasting.spells == Self.spellcasting.spells)
    }

    @Test
    func `applying(_:) with a text change changes the text of the entry`() throws {
        let change: TextChange = .addToDC(2)
        let spellcasting = try Self.spellcasting.applying(change)
        #expect(spellcasting.headerEntries == ["The mage casts spells ({@dc 15})."])
    }
}
