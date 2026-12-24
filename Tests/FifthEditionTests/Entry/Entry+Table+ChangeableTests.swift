//
//  Entry+Table+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryTableChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `Table applying(_:) changes the text of the table, and not the name`() throws {
        let value = Entry.Table(name: "wolf",
                                caption: "wolf",
                                intro: ["wolf"],
                                outro: ["wolf"],
                                colLabels: [.string("wolf"), .header(.init(entry: "wolf"))],
                                colLabelRows: [[.string("wolf")]],
                                rowLabels: ["wolf"],
                                rows: [.cells(["wolf"]), .row(.init(name: "wolf", row: ["wolf"]))],
                                footnotes: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.Table(name: "wolf",
                                                               caption: "dog",
                                                               intro: ["dog"],
                                                               outro: ["dog"],
                                                               colLabels: [
                                                                   .string("dog"),
                                                                   .header(.init(entry: "dog")),
                                                               ],
                                                               colLabelRows: [[.string("dog")]],
                                                               rowLabels: ["dog"],
                                                               rows: [
                                                                   .cells(["dog"]),
                                                                   .row(.init(name: "dog", row: ["dog"])),
                                                               ],
                                                               footnotes: ["dog"]))
    }

    @Test
    func `Table applying(_:) changes only the caption of a change in the caption`() throws {
        let value = Entry.Table(name: "wolf", caption: "wolf", rows: [.cells(["wolf"])])
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.caption])
        #expect(try value.applying(change) == Entry.Table(name: "wolf", caption: "dog", rows: [.cells(["wolf"])]))
    }

    @Test
    func `Cell applying(_:) changes the entry, and not the name`() throws {
        let value = Entry.Table.Cell(name: "wolf", entry: "wolf")
        #expect(try value.applying(Self.change) == Entry.Table.Cell(name: "wolf", entry: "dog"))
    }

    @Test
    func `HeaderCell applying(_:) changes the entry, and not the name`() throws {
        let value = Entry.Table.HeaderCell(name: "wolf", entry: "wolf")
        #expect(try value.applying(Self.change) == Entry.Table.HeaderCell(name: "wolf", entry: "dog"))
    }

    @Test
    func `Label applying(_:) changes a string`() throws {
        let value = Entry.Table.Label.string("wolf")
        #expect(try value.applying(Self.change) == .string("dog"))
    }

    @Test
    func `Row applying(_:) changes the row, and not the name`() throws {
        let value = Entry.Table.Row(name: "wolf", row: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.Table.Row(name: "wolf", row: ["dog"]))
    }

    @Test
    func `RowItem applying(_:) changes the cells`() throws {
        let value = Entry.Table.RowItem.cells(["wolf"])
        #expect(try value.applying(Self.change) == .cells(["dog"]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Table(name: "wolf", caption: "wolf", rows: [.cells(["wolf"])])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Table(
                name: "dog",
                caption: "wolf",
                rows: [.cells(["wolf"])],
            ))
    }
}
