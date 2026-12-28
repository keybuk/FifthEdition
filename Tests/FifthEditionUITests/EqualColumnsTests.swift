//
//  EqualColumnsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import CoreGraphics
import Testing
@testable import FifthEditionUI

struct EqualColumnsTests {
    @Test
    func `Columns fill the width`() {
        let columns = EqualColumns(fitting: 320, maximumCount: 3, minimumWidth: 80, spacing: 10)
        #expect(columns.count == 3)
        #expect(columns.width == 100)
        #expect(columns.totalWidth == 320)
        #expect(columns.width(of: 2) == 210)
        #expect(columns.offset(of: 0) == 0)
        #expect(columns.offset(of: 2) == 220)
    }

    @Test
    func `Columns with their minimum width all fit`() {
        let columns = EqualColumns(fitting: 260, maximumCount: 3, minimumWidth: 80, spacing: 10)
        #expect(columns.count == 3)
        #expect(columns.width == 80)
    }

    @Test
    func `Narrow width has fewer columns`() {
        let columns = EqualColumns(fitting: 250, maximumCount: 3, minimumWidth: 80, spacing: 10)
        #expect(columns.count == 2)
        #expect(columns.width == 120)
    }

    @Test
    func `One column can be narrower than the minimum`() {
        let columns = EqualColumns(fitting: 50, maximumCount: 3, minimumWidth: 80, spacing: 10)
        #expect(columns.count == 1)
        #expect(columns.width == 50)
    }

    @Test(arguments: [nil, CGFloat.infinity])
    func `Columns have their minimum width without a limit`(width: CGFloat?) {
        let columns = EqualColumns(fitting: width, maximumCount: 3, minimumWidth: 80, spacing: 10)
        #expect(columns.count == 3)
        #expect(columns.width == 80)
        #expect(columns.totalWidth == 260)
    }
}
