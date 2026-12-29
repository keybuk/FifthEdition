//
//  CharacterClass+PrintedTableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassPrintedTableTests {
    static let locale = Locale(identifier: "en_US")

    static let wizard = CharacterClass(
        name: "Wizard",
        source: "XPHB",
        features: [
            "Spellcasting|Wizard|XPHB|1",
            "Arcane Recovery|Wizard|XPHB|1",
            "Scholar|Wizard|XPHB|2",
        ],
        tableGroups: [
            ClassTableGroup(columns: ["Cantrips", "Prepared Spells"], rows: .entries([[3, 4], [3, 5]])),
            ClassTableGroup(
                title: "Spell Slots per Spell Level",
                columns: ["1", "2"],
                rows: .spellSlots([[2, 0], [3, 0], [4, 2]]),
            ),
        ],
    )

    /// Returns the text of the cells of a table.
    static func text(of table: Entry.Table) -> [[String]] {
        table.rows.map { row in
            guard case let .cells(cells) = row else { return [] }
            return cells.map { cell in
                AttributedString(entry: cell, locale: locale).map { String($0.characters) } ?? ""
            }
        }
    }

    @Test
    func `table of modern class`() {
        let table = Self.wizard.printedTable(locale: Self.locale)
        #expect(table.caption == "Wizard Features")
        #expect(table.colLabelRows == [
            [
                .header(.init(entry: "", width: 3)),
                .header(.init(entry: "", width: 2)),
                .header(.init(entry: "Spell Slots per Spell Level", width: 2)),
            ],
            [
                .string("Level"),
                .string("Proficiency Bonus"),
                .string("Class Features"),
                .string("Cantrips"),
                .string("Prepared Spells"),
                .string("1"),
                .string("2"),
            ],
        ])
        #expect(table.colStyles.count == 7)

        let text = Self.text(of: table)
        #expect(text.count == 20)
        #expect(text[0] == ["1", "+2", "Spellcasting, Arcane Recovery", "3", "4", "2", "—"])
        #expect(text[1] == ["2", "+2", "Scholar", "3", "5", "3", "—"])
        #expect(text[2] == ["3", "+2", "—", "—", "—", "4", "2"])
        #expect(text.map { $0[1] } == [
            "+2",
            "+2",
            "+2",
            "+2",
            "+3",
            "+3",
            "+3",
            "+3",
            "+4",
            "+4",
            "+4",
            "+4",
            "+5",
            "+5",
            "+5",
            "+5",
            "+6",
            "+6",
            "+6",
            "+6",
        ])
    }

    @Test
    func `names of features refer to them`() throws {
        let table = Self.wizard.printedTable(locale: Self.locale)
        guard case let .cells(cells) = table.rows[1] else {
            Issue.record("Row has a style")
            return
        }
        let attributed = try #require(AttributedString(entry: cells[2], locale: Self.locale))
        let identifier: ClassFeature.Identifier = "Scholar|Wizard|XPHB|2"
        #expect(attributed.reference == identifier.reference)
    }

    @Test
    func `table of legacy class`() {
        let cleric = CharacterClass(
            name: "Cleric",
            source: "PHB",
            hasReprint: true,
            features: [
                "Spellcasting|Cleric||1",
                .init("Channel Divinity|Cleric||2", tableDisplayName: "Channel Divinity (1/rest)"),
            ],
        )
        let table = cleric.printedTable(locale: Self.locale)
        #expect(table.caption == "The Cleric")
        #expect(table.colLabelRows == [[.string("Level"), .string("Proficiency Bonus"), .string("Features")]])

        let text = Self.text(of: table)
        #expect(text[0] == ["1st", "+2", "Spellcasting"])
        #expect(text[1] == ["2nd", "+2", "Channel Divinity (1/rest)"])
        #expect(text[2] == ["3rd", "+2", "—"])
    }

    @Test
    func `edition overrides that of the class`() {
        let table = Self.wizard.printedTable(edition: .legacy, locale: Self.locale)
        #expect(table.caption == "The Wizard")
        #expect(Self.text(of: table)[0][0] == "1st")
    }

    @Test
    func `columns of subclass follow those of class`() {
        let fighter = CharacterClass(name: "Fighter", source: "XPHB")
        let subclass = Subclass(
            name: "Eldritch Knight",
            shortName: "Eldritch Knight",
            source: "XPHB",
            characterClass: "Fighter|XPHB",
            tableGroups: [ClassTableGroup(columns: ["Cantrips"], rows: .entries([[0], [0], [2]]))],
        )
        let table = fighter.printedTable(subclass: subclass, locale: Self.locale)
        #expect(table.colLabelRows.last?.last == .string("Cantrips"))

        let text = Self.text(of: table)
        #expect(text[0] == ["1", "+2", "—", "—"])
        #expect(text[2] == ["3", "+2", "—", "2"])
        #expect(text[3] == ["4", "+2", "—", "—"])
    }

    @Test
    func `features in a box are left out when they are given`() {
        let sidekick = CharacterClass(
            name: "Expert Sidekick",
            source: "TCE",
            features: ["Sidekick Class|Expert Sidekick|TCE|1", "Helpful|Expert Sidekick|TCE|1"],
        )
        let feature = ClassFeature(
            name: "Sidekick Class",
            source: "TCE",
            characterClass: "Expert Sidekick|TCE",
            level: 1,
            form: .inset,
        )
        #expect(Self.text(of: sidekick.printedTable(locale: Self.locale))[0][2] == "Sidekick Class, Helpful")
        #expect(Self.text(of: sidekick.printedTable(using: [feature], locale: Self.locale))[0][2] == "Helpful")
    }
}
