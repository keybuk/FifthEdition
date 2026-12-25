//
//  Entry+Table+ColumnStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Testing
@testable import FifthEdition

struct EntryTableColumnStyleTests {
    @Test
    func `init(rawValue:) sets rawValue`() {
        #expect(Entry.Table.ColumnStyle(rawValue: "col-2").rawValue == "col-2")
    }

    @Test
    func `init(_:) sets rawValue`() {
        #expect(Entry.Table.ColumnStyle("col-2") == Entry.Table.ColumnStyle(rawValue: "col-2"))
    }

    @Test
    func `Initialize from a string literal`() {
        let style: Entry.Table.ColumnStyle = "col-2 text-center"
        #expect(style == Entry.Table.ColumnStyle("col-2 text-center"))
    }
}

struct EntryTableColumnStyleTextAlignmentTests {
    static let textAlignments: [(Entry.Table.ColumnStyle, Entry.Table.ColumnStyle.TextAlignment)] = [
        ("text-left", .leading),
        ("text-center", .center),
        ("text-right", .trailing),
        ("col-2 text-center", .center),
        ("text-right col-2 no-wrap", .trailing),
    ]

    @Test(arguments: textAlignments)
    func `Alignment of text`(
        style: Entry.Table.ColumnStyle,
        textAlignment: Entry.Table.ColumnStyle.TextAlignment,
    ) {
        #expect(style.textAlignment == textAlignment)
    }

    @Test(arguments: ["", "col-2", "col-2 text-enter", "text"] as [Entry.Table.ColumnStyle])
    func `No alignment of text`(style: Entry.Table.ColumnStyle) {
        #expect(style.textAlignment == nil)
    }

    @Test(arguments: [
        ("", .center, "text-center"),
        ("col-2", .leading, "col-2 text-left"),
        ("text-center col-2 no-wrap", .trailing, "text-right col-2 no-wrap"),
        ("text-center col-2 text-left", .center, "text-center col-2"),
        ("text-center col-2", nil, "col-2"),
    ] as [(Entry.Table.ColumnStyle, Entry.Table.ColumnStyle.TextAlignment?, String)])
    func `Setting alignment keeps other words`(
        style: Entry.Table.ColumnStyle,
        textAlignment: Entry.Table.ColumnStyle.TextAlignment?,
        rawValue: String,
    ) {
        var style = style
        style.textAlignment = textAlignment
        #expect(style.rawValue == rawValue)
    }
}

struct EntryTableColumnStyleWidthTests {
    static let widths: [(Entry.Table.ColumnStyle, Double)] = [
        ("col-12", 1),
        ("col-6", 0.5),
        ("col-3 text-center", 0.25),
        ("text-center col-3", 0.25),
        ("col-1-5", 0.125),
        ("col-0-6", 0.05),
    ]

    @Test(arguments: widths)
    func `Width of the column`(style: Entry.Table.ColumnStyle, width: Double) throws {
        #expect(try abs(#require(style.width) - width) < 0.000001)
    }

    @Test(arguments: ["", "text-center", "col-0", "col-13", "col-", "col-SpideySense"] as [Entry.Table.ColumnStyle])
    func `No width`(style: Entry.Table.ColumnStyle) {
        #expect(style.width == nil)
    }

    @Test(arguments: [
        ("", 1, "col-12"),
        ("text-center", 0.5, "text-center col-6"),
        ("col-3 text-center no-wrap", 0.125, "col-1-5 text-center no-wrap"),
        ("text-center col-3", 0.05, "text-center col-0-6"),
        ("text-center col-3", 2, "text-center col-12"),
        ("text-center col-3", nil, "text-center"),
    ] as [(Entry.Table.ColumnStyle, Double?, String)])
    func `Setting width keeps other words`(
        style: Entry.Table.ColumnStyle,
        width: Double?,
        rawValue: String,
    ) {
        var style = style
        style.width = width
        #expect(style.rawValue == rawValue)
    }
}
