//
//  BalancedColumnsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import CoreGraphics
import Testing
@testable import FifthEditionUI

struct BalancedColumnsTests {
    @Test
    func `Items of the same height are divided evenly`() {
        let balanced = BalancedColumns(heights: [CGFloat](repeating: 10, count: 6), spacing: 2, count: 3)
        #expect(balanced.columns == [0..<2, 2..<4, 4..<6])
        #expect(balanced.height == 22)
    }

    @Test
    func `Last column has the items that are left`() {
        let balanced = BalancedColumns(heights: [CGFloat](repeating: 10, count: 7), spacing: 2, count: 3)
        #expect(balanced.columns == [0..<3, 3..<6, 6..<7])
        #expect(balanced.height == 34)
    }

    @Test
    func `Tall item has a column of its own`() {
        let balanced = BalancedColumns(heights: [10, 10, 50, 10, 10], spacing: 0, count: 3)
        #expect(balanced.columns == [0..<2, 2..<3, 3..<5])
        #expect(balanced.height == 50)
    }

    @Test
    func `Columns are as short as they can be`() {
        let balanced = BalancedColumns(heights: [30, 10, 20, 20, 10], spacing: 0, count: 2)
        #expect(balanced.columns == [0..<2, 2..<5])
        #expect(balanced.height == 50)
    }

    @Test
    func `Fewer items than columns`() {
        let balanced = BalancedColumns(heights: [10, 20], spacing: 2, count: 4)
        #expect(balanced.columns == [0..<1, 1..<2])
        #expect(balanced.height == 20)
    }

    @Test
    func `One column has all of the items`() {
        let balanced = BalancedColumns(heights: [10, 20, 30], spacing: 2, count: 1)
        #expect(balanced.columns == [0..<3])
        #expect(balanced.height == 64)
    }

    @Test
    func `No items`() {
        let balanced = BalancedColumns(heights: [], spacing: 2, count: 3)
        #expect(balanced.columns.isEmpty)
        #expect(balanced.height == 0)
    }
}
