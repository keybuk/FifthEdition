//
//  Deity+PrintedPropertiesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct DeityPrintedPropertiesTests {
    @Test
    func `Properties are in the order of their labels`() {
        let deity = Deity(
            name: "Bane",
            alternateNames: ["The Black Hand"],
            source: "HB",
            alignment: [.lawfulEvil],
            category: "The Dead Three",
            customProperties: ["Favored Animal": "Wolf", "rank": 3],
            dogma: "Obey.",
            domains: [.war],
            favoredWeapons: "Morningstar",
            pantheon: .forgottenRealms,
            plane: "Acheron",
            province: "Tyranny",
            symbol: "Black hand",
            worshipers: "Tyrants",
        )
        #expect(deity.printedProperties == [
            .alignment([.lawfulEvil]),
            .alternateNames(["The Black Hand"]),
            .category("The Dead Three"),
            .dogma("Obey."),
            .domains([.war]),
            .custom(name: "Favored Animal", value: "Wolf"),
            .favoredWeapons("Morningstar"),
            .plane("Acheron"),
            .pantheon(.forgottenRealms),
            .province("Tyranny"),
            .custom(name: "rank", value: 3),
            .symbol("Black hand"),
            .worshipers("Tyrants"),
        ])
    }

    @Test
    func `Properties that the deity doesn't have are left out`() {
        let deity = Deity(name: "Tyr", source: "PHB", pantheon: .norse)
        #expect(deity.printedProperties == [.pantheon(.norse)])
    }

    @Test(arguments: ["", " "])
    func `Blank properties are left out`(value: String) {
        let deity = Deity(
            name: "Tyr",
            source: "HB",
            customProperties: ["Favored Animal": .string(value)],
            pantheon: .norse,
        )
        #expect(deity.printedProperties == [.pantheon(.norse)])
    }
}
