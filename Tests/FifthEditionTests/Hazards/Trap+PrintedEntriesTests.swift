//
//  Trap+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TrapPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Sections follow the description of a complex trap`() {
        let trap = Trap(
            name: "Sphere",
            source: "XGE",
            type: .complex,
            initiative: .init(.twentyAndTen, note: "but see below"),
            entries: ["A sphere rolls."],
            trigger: ["A door opens."],
            activeElements: ["It rolls."],
            countermeasures: ["Run."],
        )
        #expect(trap.printedEntries(locale: Self.locale) == [
            "A sphere rolls.",
            .entries(.init(name: "Trigger", entries: ["A door opens."])),
            .entries(.init(name: "Initiative", entries: [
                "The trap acts on initiative count 20 and initiative count 10 (but see below).",
            ])),
            .entries(.init(name: "Active Elements", entries: ["It rolls."])),
            .entries(.init(name: "Countermeasures", entries: ["Run."])),
        ])
    }

    @Test
    func `Other traps have only their description`() {
        let trap = Trap(
            name: "Net",
            source: "XDMG",
            type: .general,
            entries: ["A net falls."],
            trigger: ["A trip wire."],
        )
        #expect(trap.printedEntries(locale: Self.locale) == ["A net falls."])
    }
}
