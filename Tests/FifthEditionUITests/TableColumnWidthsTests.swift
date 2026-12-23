//
//  TableColumnWidthsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import CoreGraphics
import Testing
@testable import FifthEditionUI

struct TableColumnWidthsTests {
    /// Widths of a column of numbers, and two of text.
    static let widths = TableColumnWidths(ideal: [20, 200, 600], minimum: 120, shares: [0.2, 0.4, 0.4])

    @Test
    func `Ideal width of table is that of its columns`() {
        #expect(Self.widths.idealWidth == 820)
    }

    @Test
    func `Minimum width of column is no more than its ideal width`() {
        #expect(Self.widths.minimumWidth == 260)
    }

    @Test(arguments: [0, 100, 260])
    func `Columns have their minimum widths when table is too narrow`(width: CGFloat) {
        #expect(Self.widths.columnWidths(fitting: width) == [20, 120, 120])
    }

    @Test
    func `Columns below their ideal width share the rest`() {
        #expect(Self.widths.columnWidths(fitting: 300) == [20, 140, 140])
    }

    @Test
    func `Column at its ideal width leaves the rest to others`() {
        #expect(Self.widths.columnWidths(fitting: 500) == [20, 200, 280])
    }

    @Test
    func `Columns have their ideal widths when those fit exactly`() {
        #expect(Self.widths.columnWidths(fitting: 820) == [20, 200, 600])
    }

    @Test
    func `All columns share the rest when none need to wrap`() {
        #expect(Self.widths.columnWidths(fitting: 920) == [40, 240, 640])
    }

    @Test
    func `Shares are in proportion to each other`() {
        let widths = TableColumnWidths(ideal: [500, 500], minimum: 100, shares: [0.75, 0.25])
        #expect(widths.columnWidths(fitting: 400) == [250, 150])
    }

    @Test
    func `Columns without a share divide what others leave`() {
        let widths = TableColumnWidths(ideal: [500, 500, 500], minimum: 100, shares: [0.5, nil, nil])
        #expect(widths.columnWidths(fitting: 700) == [300, 200, 200])
    }

    @Test
    func `Columns have equal shares when none are given`() {
        let widths = TableColumnWidths(ideal: [500, 500], minimum: 100, shares: [nil, nil])
        #expect(widths.columnWidths(fitting: 400) == [200, 200])
    }

    @Test
    func `Column without a share has an equal one when others leave nothing`() {
        let widths = TableColumnWidths(ideal: [500, 500], minimum: 100, shares: [1, nil])
        #expect(widths.columnWidths(fitting: 500) == [300, 200])
    }

    @Test
    func `Table without columns has no widths`() {
        let widths = TableColumnWidths(ideal: [], minimum: 100, shares: [])
        #expect(widths.minimumWidth == 0)
        #expect(widths.columnWidths(fitting: 400).isEmpty)
    }
}
