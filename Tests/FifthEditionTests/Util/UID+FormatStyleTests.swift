//
//  UID+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct UIDFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `uid() formats name that refers to the content`() {
        let uid = UID("Shove Aside", source: "DMG")
        let formatter: UID.FormatStyle = .uid(.action).locale(Self.locale)
        let formatted = formatter.format(uid)
        #expect(formatted == "Shove Aside")

        let attributed = formatter.attributed.format(uid)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.reference == .content(.action, name: "Shove Aside", source: "DMG"))
    }

    @Test(arguments: [
        (.capitalized, "Hall of Emissaries"),
        (.unmarked, "hall of emissaries"),
    ] as [(UID.FormatStyle.Case, String)])
    func `uid() formats name in the case given`(case: UID.FormatStyle.Case, expected: String) {
        let uid = UID("hall of emissaries", source: "HB")
        let formatter: UID.FormatStyle = .uid(.bastionFacility, case: `case`).locale(Self.locale)
        #expect(formatter.format(uid) == expected)

        // The reference keeps the name of the identifier.
        let attributed = formatter.attributed.format(uid)
        #expect(attributed.reference == .content(.bastionFacility, name: "hall of emissaries", source: "HB"))
    }
}

struct UIDListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `uids() formats identifiers in the order given`() {
        let uids: [UID] = ["Shove|PHB", "Attack|PHB", "Grapple|PHB"]
        let formatter: UID.ListFormatStyle<[UID]> = .uids(.action).locale(Self.locale)
        let formatted = formatter.format(uids)
        #expect(formatted == "Shove, Attack, Grapple")

        let attributed = formatter.attributed.format(uids)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.runs.compactMap(\.reference) == [
            .content(.action, name: "Shove", source: "PHB"),
            .content(.action, name: "Attack", source: "PHB"),
            .content(.action, name: "Grapple", source: "PHB"),
        ])
    }

    @Test
    func `uids() formats a single identifier as its name`() {
        let formatter: UID.ListFormatStyle<[UID]> = .uids(.action).locale(Self.locale)
        #expect(formatter.format(["Attack|PHB"]) == "Attack")
    }

    @Test
    func `uids() formats identifiers in the case given`() {
        let formatter: UID.ListFormatStyle<[UID]> = .uids(.bastionFacility, case: .capitalized).locale(Self.locale)
        #expect(formatter.format(["lighthouse|au", "arcane study|xdmg"]) == "Lighthouse, Arcane Study")
    }
}
