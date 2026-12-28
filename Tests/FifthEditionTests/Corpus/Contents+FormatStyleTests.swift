//
//  Contents+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ContentsFormatStyleTests {
    @Test
    func `Name without ordinal`() {
        let formatted = Contents("Introduction").formatted()
        #expect(formatted == "Introduction")
    }

    @Test
    func `Name with ordinal`() {
        let formatted = Contents("Step-by-Step Characters", ordinal: .chapter(1)).formatted()
        #expect(formatted == "Chapter 1: Step-by-Step Characters")
    }

    @Test
    func `Name with abbreviated ordinal`() {
        let formatted = Contents("Conditions", ordinal: .appendix("A"))
            .formatted(.contents(ordinalStyle: .ordinal(width: .abbreviated)))
        #expect(formatted == "App. A: Conditions")
    }

    @Test
    func `Headings are not included`() {
        let formatted = Contents("Races", ordinal: .chapter(2), headers: "Dwarf", "Elf").formatted(.contents())
        #expect(formatted == "Chapter 2: Races")
    }

    @Test
    func `Attributed name holds its values`() throws {
        let contents = Contents("Races", ordinal: .chapter(2))
        let formatted = contents.formatted(.contents().attributed)
        #expect(formatted.contents == contents)

        let ordinal = try #require(formatted.range(of: "Chapter 2"))
        #expect(formatted[ordinal].ordinal == .chapter(2))
    }

    @Test
    func `Ordinal is formatted in the locale`() {
        let locale = Locale(identifier: "de_DE")
        let formatted = Contents("Races", ordinal: .chapter(1234)).formatted(.contents().locale(locale))
        #expect(formatted == "Chapter 1.234: Races")
    }
}
