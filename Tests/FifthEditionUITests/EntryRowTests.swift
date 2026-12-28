//
//  EntryRowTests.swift
//  FifthEditionUITests
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Foundation
import Testing
@testable import FifthEditionUI

struct EntryRowTests {
    @Test
    func `Entry that isn't a block is one row`() {
        let inset: Entry = .inset(.init(name: "A Note", entries: ["One.", "Two."]))
        #expect(EntryRow.rows(of: inset) == [EntryRow(depth: .title, entry: inset, id: [])])
    }

    @Test
    func `Headings on their own lines are rows`() {
        let rows = EntryRow.rows(of: .section(.init(name: "The Cellar", entries: [
            "It is dark.",
            .entries(.init(name: "Barrels", entries: [
                "There are twelve.",
                .entries(.init(name: "Behind Them", entries: ["Rats."])),
            ])),
            .hr,
        ])))
        #expect(rows == [
            EntryRow(depth: .section, entry: .section(.init(name: "The Cellar", entries: [])), id: []),
            EntryRow(depth: .title, entry: "It is dark.", id: [0]),
            EntryRow(depth: .title, entry: .entries(.init(name: "Barrels", entries: [])), id: [1]),
            EntryRow(depth: .subtitle, entry: "There are twelve.", id: [1, 0]),
            EntryRow(depth: .subtitle, entry: .entries(.init(name: "Behind Them", entries: [])), id: [1, 1]),
            EntryRow(depth: .inline, entry: "Rats.", id: [1, 1, 0]),
            EntryRow(depth: .title, entry: .hr, id: [2]),
        ])
    }

    @Test
    func `Heading that runs in to text has it in the same row`() {
        let rows = EntryRow.rows(of: .entries(.init(name: "Rats", entries: ["There are many.", "Too many."])),
                                 depth: .inline)
        #expect(rows == [
            EntryRow(depth: .inline, entry: .entries(.init(name: "Rats", entries: ["There are many."])), id: []),
            EntryRow(depth: .inline, entry: "Too many.", id: [1]),
        ])
    }

    @Test
    func `Heading with no text to run in to has its own row`() {
        let list: Entry = .list(.init(items: ["A rat.", "Another rat."]))
        let rows = EntryRow.rows(of: .entries(.init(name: "Rats", entries: [list])), depth: .inline)
        #expect(rows == [
            EntryRow(depth: .inline, entry: .entries(.init(name: "Rats", entries: [])), id: []),
            EntryRow(depth: .inline, entry: list, id: [0]),
        ])
    }

    @Test
    func `Block without a heading has only the rows of its entries`() {
        let rows = EntryRow.rows(of: .entries(.init(entries: ["One.", "Two."])))
        #expect(rows == [
            EntryRow(depth: .subtitle, entry: "One.", id: [0]),
            EntryRow(depth: .subtitle, entry: "Two.", id: [1]),
        ])
    }

    @Test
    func `Section within a block has its own depth`() {
        let rows = EntryRow.rows(of: .section(.init(name: "A", entries: ["Text."])), depth: .inline)
        #expect(rows.map(\.depth) == [.section, .title])
    }

    @Test
    func `Block with a style is one row`() {
        let credits: Entry = .entries(.init(name: "Credits", entries: ["Rats.", "More rats."], style: .centered))
        #expect(EntryRow.rows(of: credits) == [EntryRow(depth: .title, entry: credits, id: [])])
    }

    @Test(arguments: [("The Cellar", 0), ("Barrels", 0), ("Rats", 0), ("Rats", 1), ("Rat King", 0)])
    func `Every section found by the model has a row`(heading: String, index: Int) throws {
        let chapter: Entry = .section(.init(name: "The Cellar", entries: [
            .entries(.init(name: "Barrels", entries: [
                .entries(.init(entries: [.entries(.init(name: "Rats", entries: ["Squeak."]))])),
                .inset(.init(name: "Rats", entries: ["Squeak."])),
                .list(.init(items: [.item(.init(name: "Rat King", entry: "Squeak!"))])),
            ])),
        ]))
        let indexPath = try #require(chapter.indexPath(ofSection: heading, index: index))
        #expect(EntryRow.rows(of: chapter).contains { $0.id == indexPath })
    }
}
