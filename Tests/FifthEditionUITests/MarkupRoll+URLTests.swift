//
//  MarkupRoll+URLTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import Foundation
import Testing
@testable import FifthEditionUI

struct MarkupRollURLTests {
    static let rolls: [MarkupRoll] = [
        .hit(.modifier(5), name: nil),
        .hit(.special("<$to_hit__str$>"), name: nil),
        .damage(.dice(2 * .d6 + 3), name: "Bite & Claw?", type: "fire"),
        .dice(.alternatives([.dice(.d6), .dice(.d8)]), name: nil),
        .leveledDice(MarkupLeveledDice(base: .dice(2 * .d6),
                                       increment: .dice(.d6),
                                       levels: [1, 3, 5, 7, 9],
                                       mode: .psiPoints)),
        .hitPoints(19 * .d12 + 133, given: nil),
        .hitPoints(19 * .d12 + 133, given: 128),
        .recharge(5),
        .savingThrow(ability: .strength, modifier: .modifier(5), name: nil),
        .spellAttack,
    ]

    @Test(arguments: rolls)
    func `url round-trips`(roll: MarkupRoll) throws {
        let url = try #require(roll.url)
        #expect(MarkupRoll(url: url) == roll)
    }

    @Test(arguments: [
        "https://5e.tools",
        "fifthedition:reference?value=%7B%7D",
        "fifthedition:roll",
        "fifthedition:roll?value=2d6",
    ])
    func `init returns nil for another URL`(string: String) throws {
        let url = try #require(URL(string: string))
        #expect(MarkupRoll(url: url) == nil)
    }

    @Test
    func `init returns nil for the URL of a reference`() throws {
        let url = try #require(MarkupReference.content(.spell, name: "fireball", source: nil).url)
        #expect(MarkupRoll(url: url) == nil)
    }
}
