//
//  Ordinal+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct OrdinalFormatStyleTests {
    @Test(arguments: [
        (.chapter(1), "Chapter 1"),
        (.appendix("A"), "Appendix A"),
        (.part(2), "Part 2"),
        (.episode(3), "Episode 3"),
        (.level(4), "Level 4"),
        (.section(5), "Section 5"),
    ] as [(Ordinal, String)])
    func `Ordinal with a number`(ordinal: Ordinal, expected: String) {
        let formatted = ordinal.formatted()
        #expect(formatted == expected)
    }

    @Test(arguments: [
        (.chapter(), "Chapter"),
        (.appendix(), "Appendix"),
        (.part(), "Part"),
        (.episode(), "Episode"),
        (.level(), "Level"),
        (.section(), "Section"),
    ] as [(Ordinal, String)])
    func `Ordinal without a number`(ordinal: Ordinal, expected: String) {
        let formatted = ordinal.formatted(.ordinal(width: .wide))
        #expect(formatted == expected)
    }

    @Test(arguments: [
        (.chapter(1), "Ch. 1"),
        (.appendix("A"), "App. A"),
        (.part(2), "Part 2"),
        (.episode(3), "Ep. 3"),
        (.level(4), "Level 4"),
        (.section(5), "Sec. 5"),
    ] as [(Ordinal, String)])
    func `Abbreviated ordinal`(ordinal: Ordinal, expected: String) {
        let formatted = ordinal.formatted(.ordinal(width: .abbreviated))
        #expect(formatted == expected)
    }

    @Test(arguments: [
        (.chapter(), "Ch."),
        (.appendix(), "App."),
        (.part(), "Part"),
        (.episode(), "Ep."),
        (.level(), "Level"),
        (.section(), "Sec."),
    ] as [(Ordinal, String)])
    func `Abbreviated ordinal without a number`(ordinal: Ordinal, expected: String) {
        let formatted = ordinal.formatted(.ordinal(width: .abbreviated))
        #expect(formatted == expected)
    }

    @Test
    func `Attributed ordinal holds its value`() {
        let formatted = Ordinal.chapter(1).formatted(.ordinal().attributed)
        #expect(formatted.ordinal == .chapter(1))
    }

    @Test
    func `Number is formatted in the locale`() {
        let locale = Locale(identifier: "de_DE")
        let formatted = Ordinal.chapter(1234).formatted(.ordinal().locale(locale))
        #expect(formatted == "Chapter 1.234")
    }
}
