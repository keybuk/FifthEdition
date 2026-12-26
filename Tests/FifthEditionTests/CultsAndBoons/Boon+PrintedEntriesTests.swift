//
//  Boon+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BoonPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Ability scores and spells are listed before the description`() {
        let boon = Boon(
            name: "Demonic Boon of Orcus",
            source: "MTF",
            type: .demonic,
            abilityScoreAdjustment: "Up to a +4 bonus to Wisdom",
            signatureSpells: "{@spell False life} (1st level)",
            entries: ["Orcus grants undeath."],
        )
        #expect(boon.printedEntries(locale: Self.locale) == [
            .list(.init(
                items: [
                    .item(.init(name: "Ability Score Adjustment:", entry: "Up to a +4 bonus to Wisdom")),
                    .item(.init(name: "Signature Spells:", entry: "{@spell False life} (1st level)")),
                ],
                style: .hangNoTitle,
            )),
            "Orcus grants undeath.",
        ])
    }

    @Test
    func `A boon without details has only its description`() {
        let boon = Boon(
            name: "Demonic Boon of Balor",
            source: "MTF",
            type: .demonic,
            entries: ["The recipient explodes."],
        )
        #expect(boon.printedEntries(locale: Self.locale) == ["The recipient explodes."])
    }
}
