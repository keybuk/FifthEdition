//
//  CharacterClass+PrintedEntriesTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    static let barbarian = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
        features: [
            "Rage|Barbarian|XPHB|1",
            .init("Barbarian Subclass|Barbarian|XPHB|3", subclassGain: .additional),
            "Primal Knowledge|Barbarian|XPHB|3",
            "Extra Attack|Barbarian|XPHB|5",
            "Feral Instinct|Barbarian|XPHB|7",
        ],
    )

    static let features = [
        ClassFeature(
            name: "Rage",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 1,
            entries: ["You can imbue yourself with a primal power."],
        ),
        ClassFeature(
            name: "Barbarian Subclass",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 3,
            entries: ["You gain a subclass."],
        ),
    ]

    @Test
    func `printedEntries(using:) prints features in order`() {
        #expect(Self.barbarian.printedEntries(using: Self.features, locale: Self.locale) == [
            .entries(.init(name: "Level 1: Rage", entries: ["You can imbue yourself with a primal power."])),
            .entries(.init(name: "Level 3: Barbarian Subclass", entries: ["You gain a subclass."])),
            .entries(.init(name: "Level 3: Primal Knowledge", entries: [])),
            .entries(.init(name: "Level 5: Extra Attack", entries: [])),
            .entries(.init(name: "Level 7: Feral Instinct", entries: [])),
        ])
    }

    @Test
    func `printedEntries(using:edition:) leaves out levels in legacy edition`() {
        let entries = Self.barbarian.printedEntries(using: Self.features, edition: .legacy, locale: Self.locale)
        #expect(entries.first == .entries(.init(
            name: "Rage",
            entries: ["You can imbue yourself with a primal power."],
        )))
    }

    @Test
    func `printedEntries(using:subclass:) prints features of subclass where they are gained`() {
        let entries = Self.barbarian.printedEntries(
            using: Self.features,
            subclass: SubclassPrintedEntriesTests.berserker,
            subclassFeatures: SubclassPrintedEntriesTests.features,
            locale: Self.locale,
        )
        #expect(entries == [
            .entries(.init(name: "Level 1: Rage", entries: ["You can imbue yourself with a primal power."])),
            .entries(.init(name: "Level 3: Barbarian Subclass", entries: ["You gain a subclass."])),
            .entries(.init(name: "Path of the Berserker", entries: [
                "Channel rage into violent fury.",
                .entries(.init(name: "Level 3: Frenzy", entries: ["You deal extra damage."])),
            ])),
            .entries(.init(name: "Level 3: Primal Knowledge", entries: [])),
            .entries(.init(name: "Level 5: Extra Attack", entries: [])),
            // No feature of the class gives this one, so it follows the last one of a lower level.
            .entries(.init(entries: [
                .entries(.init(name: "Level 6: Mindless Rage", entries: ["You have immunity."])),
            ])),
            .entries(.init(name: "Level 7: Feral Instinct", entries: [])),
        ])
    }

    @Test
    func `printedEntries(using:subclass:) leaves out levels of subclass from other edition`() {
        var subclass = SubclassPrintedEntriesTests.berserker
        subclass.edition = .legacy
        let entries = Self.barbarian.printedEntries(
            using: Self.features,
            subclass: subclass,
            subclassFeatures: SubclassPrintedEntriesTests.features,
            locale: Self.locale,
        )
        #expect(entries.contains(.entries(.init(name: "Path of the Berserker", entries: [
            "Channel rage into violent fury.",
            .entries(.init(name: "Frenzy", entries: ["You deal extra damage."])),
        ]))))
    }
}
