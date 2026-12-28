//
//  Entry+Table+RollsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct EntryTableRollsTests {
    @Test(arguments: [
        (.dice(.d100), "{@dice 1d100|d100}"),
        (.dice(.d12) + .dice(.d8), "{@dice 1d12 + 1d8|d12 + d8}"),
        (.dice(.d6, count: 2), "{@dice 2d6|2d6}"),
        (.dice(.d6, count: 11), "{@dice 11d6|11d6}"),
        (nil, ""),
    ] as [(Dice?, String)])
    func `Label leaves out a count of one`(dice: Dice?, label: String) {
        #expect(Entry.Table.Label(rolling: dice) == .string(label))
    }

    @Test(arguments: [
        (1...4, .dice(.d6), .range(min: 1, max: 4)),
        (6...6, .dice(.d6), .exact(6)),
        (7...7, .dice(.d100), .exact(7, pad: true)),
        (97...100, .dice(.d100), .range(min: 97, max: 0, pad: true)),
        (100...100, .dice(.d100), .exact(0, pad: true)),
        (97...100, nil, .range(min: 97, max: 100)),
    ] as [(ClosedRange<Int>, Dice?, Entry.Table.Cell.Roll)])
    func `Cell pads only percentile rolls`(rolls: ClosedRange<Int>, dice: Dice?, roll: Entry.Table.Cell.Roll) {
        #expect(Entry.Table.Cell.Roll(matching: rolls, of: dice) == roll)
    }
}
