//
//  Die+OperationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Testing

struct DieOperationTests {
    @Test
    func `+ adds two dice`() {
        let dice: Dice = .d8 + .d6
        #expect(dice == .operation(.add, .dice(.d8), .dice(.d6)))
    }

    @Test
    func `- subtracts a die from another`() {
        let dice: Dice = .d8 - .d6
        #expect(dice == .operation(.subtract, .dice(.d8), .dice(.d6)))
    }

    @Test
    func `* of two dice rolls the number of dice`() {
        let dice: Dice = .d6 * .d4
        #expect(dice == .dice(.d4, count: .dice(.d6)))
    }

    @Test
    func `/ divides a die by another`() {
        let dice: Dice = .d8 / .d6
        #expect(dice == .operation(.divide, .dice(.d8), .dice(.d6)))
    }
}
