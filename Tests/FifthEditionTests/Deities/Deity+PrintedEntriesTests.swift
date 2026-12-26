//
//  Deity+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeityPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    static let symbol = Entry.Image(href: .path("deities/tyr.webp"))

    @Test
    func `Symbol comes before the description`() {
        let deity = Deity(
            name: "Tyr",
            source: "PHB",
            pantheon: .norse,
            entries: ["Tyr is brave."],
            symbolImage: Self.symbol,
        )
        #expect(deity.printedEntries(locale: Self.locale) == [
            .image(.init(href: .path("deities/tyr.webp"), style: .deitySymbol)),
            "Tyr is brave.",
        ])
    }

    @Test
    func `Note comes before the description of a deity that adds to another`() throws {
        let deity = Deity(
            name: "Bahgtru",
            source: "VGM",
            extensionOf: "Bahgtru|Orc|SCAG",
            pantheon: .orc,
            entries: ["Bahgtru is strong."],
        )
        let entries = deity.printedEntries(locale: Self.locale)
        #expect(entries == [
            "{@note This deity adds to {@deity Bahgtru|Orc|SCAG} (SCAG), with more information from VGM.}",
            "Bahgtru is strong.",
        ])

        guard case let .string(note) = entries.first else {
            Issue.record("Note is not text")
            return
        }
        let attributed = try AttributedString(markup: note, locale: Self.locale)
        #expect(String(attributed.characters)
            == "This deity adds to Bahgtru (SCAG), with more information from VGM.")
        #expect(attributed.runs.contains {
            $0.reference == .deity(name: "Bahgtru", pantheon: "Orc", source: "SCAG")
        })
    }

    @Test
    func `Deity with nothing to describe has no entries`() {
        let deity = Deity(name: "Tyr", source: "PHB", pantheon: .norse)
        #expect(deity.printedEntries(locale: Self.locale) == [])
    }
}
