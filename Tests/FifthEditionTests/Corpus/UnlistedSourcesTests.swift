//
//  UnlistedSourcesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct UnlistedSourcesTests {
    static let sources: [UnlistedSource] = UnlistedSources().unlistedSource

    @Test
    func `Source has name and publication date`() throws {
        let source = try #require(Self.sources.first { $0.source == "SADS" })
        #expect(source.name == "Sapphire Anniversary Dice Set")
        #expect(source.published == Date(year: 2019, month: 12, day: 12))
    }

    @Test
    func `Every source has a publication date`() {
        #expect(Self.sources.filter { $0.published == nil } == [])
    }

    @Test
    func `Every source is listed once`() {
        #expect(Set(Self.sources.map(\.source)).count == Self.sources.count)
    }

    @Test
    func `edition follows from the publication date`() {
        #expect(UnlistedSource(name: "Vecna Dossier", source: "VD", published: Date(year: 2022, month: 6, day: 9))
            .edition == .legacy)
        #expect(UnlistedSource(name: "Dragon Delves", source: "DrDe", published: Date(year: 2025, month: 7, day: 8))
            .edition == .modern)
        #expect(UnlistedSource(name: "Homebrew", source: "HB").edition == nil)
    }
}
