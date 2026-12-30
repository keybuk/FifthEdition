//
//  ClassTableGroup+ChangeableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct ClassTableGroupChangeableTests {
    static let group = ClassTableGroup(
        title: "Spell Slots per Spell Level",
        columns: ["{@filter 1|spells|level=1|class=Paladin}"],
        rows: .spellSlots([[2]]),
    )

    @Test
    func `Labels of columns are changed inside tags`() throws {
        let replacement = Replacement("class=Paladin", replacement: "class=Death Knight", isTagInsensitive: true)
        var expected = Self.group
        expected.columns = ["{@filter 1|spells|level=1|class=Death Knight}"]
        #expect(try Self.group.applying(.replace(replacement, in: [.columnLabels])) == expected)
    }

    @Test
    func `Labels of columns are not changed by default`() throws {
        let replacement = Replacement("class=Paladin", replacement: "class=Death Knight", isTagInsensitive: true)
        #expect(try Self.group.applying(.replace(replacement)) == Self.group)
    }

    @Test
    func `Name is the title`() {
        var group = Self.group
        #expect(group.name == "Spell Slots per Spell Level")

        group.name = "Spell Slots"
        #expect(group.title == "Spell Slots")

        group.title = nil
        #expect(group.name == "")
    }
}
