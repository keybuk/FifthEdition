//
//  Psionic+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsionicPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Psychic focus and modes follow the description`() {
        let psionic = Psionic(
            name: "Adaptive Body",
            source: "UATheMysticClass",
            type: .discipline,
            order: .immortal,
            entries: ["You can alter your body."],
            focus: "You don't need to breathe.",
            modes: [
                .init(name: "Environmental Adaptation", cost: 2...2, entries: ["You ignore extreme cold."]),
                .init(
                    name: "Energy Immunity",
                    cost: 7...7,
                    concentration: .init(1, .hour),
                    entries: ["You grant immunity to fire."],
                ),
            ],
        )
        #expect(psionic.printedEntries(locale: Self.locale) == [
            "You can alter your body.",
            .entries(.init(name: "Psychic Focus", entries: ["You don't need to breathe."])),
            .entries(.init(name: "Environmental Adaptation (2 psi)", entries: ["You ignore extreme cold."])),
            .entries(.init(name: "Energy Immunity (7 psi; conc., 1 hr.)", entries: ["You grant immunity to fire."])),
        ])
    }

    @Test
    func `Modes only have the details that they need`() {
        let psionic = Psionic(
            name: "Web Slinging",
            source: "HB",
            type: .discipline,
            modes: [
                .init(name: "Swing", entries: ["You swing from a web."]),
                .init(name: "Climb", concentration: .init(10, .minute), entries: ["You climb a wall."]),
            ],
        )
        #expect(psionic.printedEntries(locale: Self.locale) == [
            .entries(.init(name: "Swing", entries: ["You swing from a web."])),
            .entries(.init(name: "Climb (conc., 10 min.)", entries: ["You climb a wall."])),
        ])
    }

    @Test
    func `Submodes are listed after the text of their mode`() {
        let psionic = Psionic(
            name: "Bestial Form",
            source: "UATheMysticClass",
            type: .discipline,
            modes: [
                .init(
                    name: "Bestial Transformation",
                    entries: ["You alter your form."],
                    submodes: [
                        .init(name: "Amphibious", cost: 2...2, entries: ["You gain gills."]),
                        .init(name: "Flight", cost: 5...5, entries: ["You gain wings."]),
                    ],
                ),
            ],
        )
        #expect(psionic.printedEntries(locale: Self.locale) == [
            .entries(.init(name: "Bestial Transformation", entries: [
                "You alter your form.",
                .list(.init(
                    items: [
                        .item(.init(name: "Amphibious (2 psi)", entries: ["You gain gills."])),
                        .item(.init(name: "Flight (5 psi)", entries: ["You gain wings."])),
                    ],
                    style: .hangNoTitle,
                )),
            ])),
        ])
    }

    @Test
    func `A talent has only its description`() {
        let psionic = Psionic(name: "Beacon", source: "UATheMysticClass", type: .talent, entries: ["You glow."])
        #expect(psionic.printedEntries(locale: Self.locale) == ["You glow."])
    }
}
