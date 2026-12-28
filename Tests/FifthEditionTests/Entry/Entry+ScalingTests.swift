//
//  Entry+ScalingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct EntryScalingTests {
    static let ingredient: Entry = .ingredient(.init(entry: "{=amount1} eggs", amounts: [1: 2]))
    static let scaled: Entry = .ingredient(.init(
        entry: "{=amount1} eggs",
        amounts: [1: 4],
        originalAmounts: [1: 2],
    ))

    @Test(arguments: [
        (ingredient, scaled),
        (.section(.init(entries: [ingredient])), .section(.init(entries: [scaled]))),
        (
            .entries(.init(name: "Glaze", entries: ["Salt", ingredient])),
            .entries(.init(name: "Glaze", entries: ["Salt", scaled])),
        ),
        (.inset(.init(entries: [ingredient])), .inset(.init(entries: [scaled]))),
        (.list(.init(items: [ingredient])), .list(.init(items: [scaled]))),
        ("2 eggs", "2 eggs"),
    ] as [(Entry, Entry)])
    func `Ingredients in an entry are scaled`(entry: Entry, expected: Entry) {
        #expect(entry.scaled(by: 2) == expected)
    }
}
