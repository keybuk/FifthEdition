//
//  Subclass+PrintedEntriesTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    static let berserker = Subclass(
        name: "Path of the Berserker",
        shortName: "Berserker",
        source: "XPHB",
        characterClass: "Barbarian|XPHB",
        features: [
            "Path of the Berserker|Barbarian|XPHB|Berserker|XPHB|3",
            "Mindless Rage|Barbarian|XPHB|Berserker|XPHB|6",
        ],
    )

    static let features = [
        SubclassFeature(
            name: "Path of the Berserker",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 3,
            entries: [
                "Channel rage into violent fury.",
                .refSubclassFeature(.init("Frenzy|Barbarian|XPHB|Berserker|XPHB|3")),
            ],
        ),
        SubclassFeature(
            name: "Frenzy",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 3,
            entries: ["You deal extra damage."],
        ),
        SubclassFeature(
            name: "Mindless Rage",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 6,
            entries: ["You have immunity."],
        ),
    ]

    @Test
    func `printedEntries(using:) prints introduction and then features`() {
        #expect(Self.berserker.printedEntries(using: Self.features, locale: Self.locale) == [
            "Channel rage into violent fury.",
            .entries(.init(name: "Level 3: Frenzy", entries: ["You deal extra damage."])),
            .entries(.init(name: "Level 6: Mindless Rage", entries: ["You have immunity."])),
        ])
    }

    @Test
    func `printedEntries(using:edition:) leaves out levels in legacy edition`() {
        let entries = Self.berserker.printedEntries(using: Self.features, edition: .legacy, locale: Self.locale)
        #expect(entries == [
            "Channel rage into violent fury.",
            .entries(.init(name: "Frenzy", entries: ["You deal extra damage."])),
            .entries(.init(name: "Mindless Rage", entries: ["You have immunity."])),
        ])
    }

    @Test
    func `printedEntries(using:) prints name of missing feature`() {
        let features = Array(Self.features.prefix(1))
        #expect(Self.berserker.printedEntries(using: features, locale: Self.locale) == [
            "Channel rage into violent fury.",
            .refSubclassFeature(.init("Frenzy|Barbarian|XPHB|Berserker|XPHB|3")),
            .entries(.init(name: "Level 6: Mindless Rage", entries: [])),
        ])
    }

    @Test
    func `printedEntries(using:) does not print feature within itself`() {
        let subclass = Subclass(
            name: "Loop",
            shortName: "Loop",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            features: ["Spin|Barbarian|XPHB|Loop|XPHB|3"],
        )
        let reference: Entry = .refSubclassFeature(.init("Spin|Barbarian|XPHB|Loop|XPHB|3"))
        let feature = SubclassFeature(
            name: "Spin",
            source: "XPHB",
            subclass: "Loop|Barbarian|XPHB|XPHB",
            level: 3,
            entries: [reference],
        )
        #expect(subclass.printedEntries(using: [feature], locale: Self.locale) == [
            .entries(.init(name: "Level 3: Spin", entries: [reference])),
        ])
    }
}
