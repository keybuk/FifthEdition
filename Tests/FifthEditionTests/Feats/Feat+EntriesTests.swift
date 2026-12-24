//
//  Feat+EntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FeatEntriesTests {
    static let locale = Locale(identifier: "en_US")

    static let increase: Entry = "Increase your Charisma score by 1, to a maximum of 20."

    static func feat(
        abilityScoreIncreases: [AbilityScoreIncrease] = [AbilityScoreIncrease([.charisma: 1])],
        entries: [Entry],
    ) -> Feat {
        Feat(name: "Actor", source: "PHB", abilityScoreIncreases: abilityScoreIncreases, entries: entries)
    }

    @Test
    func `Increase is the first item of a list`() {
        let feat = Self.feat(entries: ["You gain the following benefits:", .list(.init(items: ["You can act."]))])
        #expect(feat.printedEntries(locale: Self.locale) == [
            "You gain the following benefits:",
            .list(.init(items: [Self.increase, "You can act."])),
        ])
    }

    @Test
    func `Increase is a named item among others`() {
        let item: Entry = .item(.init(name: "Impersonation.", entry: "You can act."))
        let feat = Self.feat(entries: [.list(.init(items: [item]))])
        #expect(feat.printedEntries(locale: Self.locale) == [
            .list(.init(items: [.item(.init(name: "Ability Score Increase.", entry: Self.increase)), item])),
        ])
    }

    @Test
    func `Increase comes before the first named entry`() {
        let entry: Entry = .entries(.init(name: "Impersonation", entries: ["You can act."]))
        let feat = Self.feat(entries: ["You gain the following benefits.", entry])
        #expect(feat.printedEntries(locale: Self.locale) == [
            "You gain the following benefits.",
            .entries(.init(name: "Ability Score Increase", entries: [Self.increase])),
            entry,
        ])
    }

    @Test
    func `Increase comes before plain text`() {
        let feat = Self.feat(entries: ["You can act."])
        #expect(feat.printedEntries(locale: Self.locale) == [Self.increase, "You can act."])
    }

    @Test
    func `Text of a choice keeps its markup`() {
        let feat = Self.feat(
            abilityScoreIncreases: [
                AbilityScoreIncrease(choice: .init(from: [.charisma], text: "Increase {@b that} score.")),
            ],
            entries: [],
        )
        #expect(feat.printedEntries(locale: Self.locale) == ["Increase {@b that} score."])
    }

    @Test
    func `Hidden increase isn't added`() {
        let feat = Self.feat(
            abilityScoreIncreases: [AbilityScoreIncrease([.charisma: 1], isHidden: true)],
            entries: ["You can act."],
        )
        #expect(feat.printedEntries(locale: Self.locale) == ["You can act."])
    }
}
