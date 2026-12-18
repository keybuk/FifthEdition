//
//  MarkupStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import Foundation
import Testing
@testable import FifthEditionUI

struct DefaultMarkupStyleTests {
    /// Resolves markup in the default style, using a fixed locale.
    /// - Parameter markup: String containing markup.
    /// - Returns: Attributed string to display.
    private func resolve(_ markup: String) -> AttributedString {
        let attributed = MarkupFormatStyle(locale: Locale(identifier: "en_US")).attributed.format(markup)
        return DefaultMarkupStyle().resolve(attributed)
    }

    @Test
    func `reference has a link to it`() throws {
        let resolved = resolve("Cast {@spell fireball|XPHB} now.")
        let url = try #require(MarkupReference.content(.spell, name: "fireball", source: "XPHB").url)
        #expect(resolved.runs.map(\.link) == [nil, url, nil])
    }

    @Test
    func `roll has a link to it`() throws {
        let resolved = resolve("{@hit 5} to hit.")
        let url = try #require(MarkupRoll.hit(.modifier(5), name: nil).url)
        let run = try #require(resolved.runs.first { $0.roll != nil })
        #expect(run.link == url)
    }

    @Test
    func `link is kept`() {
        let resolved = resolve("{@link the website|https://5e.tools}")
        #expect(resolved.runs.map(\.link) == [URL(string: "https://5e.tools")])
    }

    @Test
    func `text without a reference has no link`() {
        let resolved = resolve("{@b Disadvantage} on the roll.")
        #expect(resolved.runs.allSatisfy { $0.link == nil })
    }
}
