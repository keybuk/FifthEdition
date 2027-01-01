//
//  SourceEditionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SourceEditionsTests {
    static let editions = SourceEditions(
        books: [
            Book(
                name: "Volo's Guide to Monsters",
                id: "VGM",
                source: "VGM",
                group: .supplement,
                published: Date(year: 2016, month: 11, day: 15),
                contents: [],
            ),
            Book(
                name: "Player's Handbook (2024)",
                id: "XPHB",
                source: "XPHB",
                group: .core,
                published: Date(year: 2024, month: 9, day: 17),
                contents: [],
            ),
        ],
        adventures: [],
    )

    @Test
    func `Edition of a book is that of the book`() {
        #expect(Self.editions["VGM"] == .legacy)
        #expect(Self.editions["XPHB"] == .modern)
    }

    @Test
    func `Edition of an unlisted source follows from its date`() {
        #expect(Self.editions["SADS"] == .legacy)
        #expect(Self.editions["DrDe"] == .modern)
    }

    @Test
    func `Edition of an unknown source is nil`() {
        #expect(Self.editions["HB"] == nil)
    }

    @Test
    func `Editions are initialized from a dictionary`() {
        let editions = ["MM": Edition.legacy]
        #expect(SourceEditions(editions) == ["MM": .legacy])
    }

    @Test
    func `Default edition is that of any source without its own`() {
        var editions = SourceEditions(default: .legacy)
        editions["XMM"] = .modern
        #expect(editions["GreatDale"] == .legacy)
        #expect(editions["XMM"] == .modern)
    }
}
