//
//  TelepathyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TelepathyFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `telepathy() formats range`() {
        let telepathy = Telepathy.telepathy(range: 60)

        let formatter = Telepathy.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(telepathy)
        #expect(formatted == "telepathy 60 ft.")

        let attributed = formatter.attributed.format(telepathy)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.telepathy == telepathy)
    }

    @Test
    func `telepathy() formats range with note`() {
        let telepathy = Telepathy.telepathy(range: 60, note: "(other goblins only)")

        let formatter = Telepathy.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(telepathy)
        #expect(formatted == "telepathy 60 ft. (other goblins only)")

        let attributed = formatter.attributed.format(telepathy)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.telepathy == telepathy)
    }

    @Test
    func `telepathy() formats special`() {
        let telepathy = Telepathy.special("telepathy 1 mile")

        let formatter = Telepathy.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(telepathy)
        #expect(formatted == "telepathy 1 mile")

        let attributed = formatter.attributed.format(telepathy)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.telepathy == telepathy)
    }
}

struct TelepathyInitStringTests {
    @Test
    func `init(string:) parses telepathy with range`() {
        let telepathy = Telepathy(string: "telepathy 60 ft.")
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(string:) parses capitalized telepathy`() {
        let telepathy = Telepathy(string: "Telepathy 60 ft.")
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(string:) parses telepathy without whitespace`() {
        let telepathy = Telepathy(string: "telepathy 60ft.")
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(string:) parses telepathy with capitalized unit`() {
        let telepathy = Telepathy(string: "Telepathy 60 Ft.")
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(string:) parses telepathy with verbose unit`() {
        let telepathy = Telepathy(string: "telepathy 60 feet")
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(string:) parses telepathy without unit`() {
        let telepathy = Telepathy(string: "telepathy 60")
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(string:) parses additional text after telepathy as note`() {
        let telepathy = Telepathy(string: "telepathy 60 ft. (other goblins only)")
        #expect(telepathy == .telepathy(range: 60, note: "(other goblins only)"))
    }

    @Test
    func `init(string:) parses special rule`() {
        let telepathy = Telepathy(string: "telepathy 1 mile")
        #expect(telepathy == .special("telepathy 1 mile"))
    }

    @Test
    func `init(string:) parses range too large for Int as special rule`() {
        let telepathy = Telepathy(string: "telepathy 99999999999999999999 ft.")
        #expect(telepathy == .special("telepathy 99999999999999999999 ft."))
    }
}

struct TelepathyInitTests {
    @Test
    func `init(integerLiteral:) sets telepathy`() {
        let telepathy: Telepathy = 60
        #expect(telepathy == .telepathy(range: 60))
    }

    @Test
    func `init(stringLiteral:) sets special`() {
        let telepathy: Telepathy = "telepathy 1 mile"
        #expect(telepathy == .special("telepathy 1 mile"))
    }
}

struct TelepathyStringTests {
    @Test
    func `string returns string and range`() {
        let telepathy = Telepathy.telepathy(range: 60)
        #expect(telepathy.string == "telepathy 60 ft.")
    }

    @Test
    func `string returns note`() {
        let telepathy = Telepathy.telepathy(range: 60, note: "(other goblins only)")
        #expect(telepathy.string == "telepathy 60 ft. (other goblins only)")
    }

    @Test
    func `string returns special`() {
        let telepathy = Telepathy(string: "telepathy 1 mile")
        #expect(telepathy.string == "telepathy 1 mile")
    }
}
