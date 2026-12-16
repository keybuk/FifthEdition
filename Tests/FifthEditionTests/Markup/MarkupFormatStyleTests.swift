//
//  MarkupFormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct MarkupFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `markup formats text without tags unmodified`() {
        let formatter: MarkupFormatStyle = .markup.locale(Self.locale)
        let formatted = formatter.format("in bear form")
        #expect(formatted == "in bear form")

        let attributed = formatter.attributed.format("in bear form")
        #expect(attributed == AttributedString("in bear form"))
    }

    @Test
    func `markup replaces tag with display text`() throws {
        let formatter: MarkupFormatStyle = .markup.locale(Self.locale)
        let formatted = formatter.format("with {@spell mage armor}")
        #expect(formatted == "with mage armor")

        let attributed = formatter.attributed.format("with {@spell mage armor}")
        #expect(String(attributed.characters) == formatted)

        let range = try #require(attributed.range(of: "mage armor"))
        #expect(attributed[range].reference == .content(.spell, name: "mage armor", source: nil))
    }

    @Test
    func `markup sets attributes of styled text`() throws {
        let formatter: MarkupFormatStyle = .markup.locale(Self.locale)
        let formatted = formatter.format("{@b bold} text")
        #expect(formatted == "bold text")

        let attributed = formatter.attributed.format("{@b bold} text")
        #expect(String(attributed.characters) == formatted)

        let range = try #require(attributed.range(of: "bold"))
        #expect(attributed[range].inlinePresentationIntent == .stronglyEmphasized)
    }

    @Test
    func `markup generates text in locale`() {
        let formatter: MarkupFormatStyle = .markup.locale(Self.locale)
        let formatted = formatter.format("{@h}5 damage")
        #expect(formatted == "Hit: 5 damage")

        let attributed = formatter.attributed.format("{@h}5 damage")
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `markup formats text with unknown tag unmodified`() {
        let formatter: MarkupFormatStyle = .markup.locale(Self.locale)
        let formatted = formatter.format("an {@unknown tag}")
        #expect(formatted == "an {@unknown tag}")

        let attributed = formatter.attributed.format("an {@unknown tag}")
        #expect(attributed == AttributedString("an {@unknown tag}"))
    }
}
