//
//  Cult+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CultPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Goals, cultists and spells are listed before the description`() {
        let cult = Cult(
            name: "Cult of Levistus",
            source: "MTF",
            type: .diabolical,
            goal: "Survival",
            cultists: "{@creature Assassin}",
            signatureSpells: "{@spell Blade ward} (cantrip)",
            entries: ["Levistus is trapped in ice."],
        )
        #expect(cult.printedEntries(locale: Self.locale) == [
            .list(.init(
                items: [
                    .item(.init(name: "Goals:", entry: "Survival")),
                    .item(.init(name: "Typical Cultists:", entry: "{@creature Assassin}")),
                    .item(.init(name: "Signature Spells:", entry: "{@spell Blade ward} (cantrip)")),
                ],
                style: .hangNoTitle,
            )),
            "Levistus is trapped in ice.",
        ])
    }

    @Test
    func `Only the details that a cult has are listed`() {
        let cult = Cult(name: "Cult of Belzenlok", source: "PSD", cultists: "{@creature Cultist}", entries: [])
        #expect(cult.printedEntries(locale: Self.locale) == [
            .list(.init(
                items: [.item(.init(name: "Typical Cultists:", entry: "{@creature Cultist}"))],
                style: .hangNoTitle,
            )),
        ])
    }

    @Test
    func `A cult without details has only its description`() {
        let cult = Cult(name: "Cult of the Eternal Flame", source: "PotA", entries: ["Everything burns."])
        #expect(cult.printedEntries(locale: Self.locale) == ["Everything burns."])
    }
}
