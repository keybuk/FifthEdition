//
//  PublishedCorpus+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Foundation
import Testing

struct PublishedCorpusReferenceTests {
    /// Table of contents with headings that have the same name.
    static let contents = [
        Contents("Introduction"),
        Contents("The Cellar",
                 ordinal: .chapter(1),
                 headers:
                 "Treasure",
                 .init("Rats", depth: 1),
                 .init("TREASURE", depth: 1),
                 .init("Treasure", index: 7),
                 .init("Treasure", statblock: .named(source: nil))),
    ]

    /// Adventure with the table of contents.
    static let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: Date(timeIntervalSince1970: 0),
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        contents: contents,
    )

    /// Book with the table of contents.
    static let book = Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: Date(timeIntervalSince1970: 0),
        contents: contents,
    )

    @Test
    func `Chapter`() {
        #expect(Self.adventure.reference(toChapter: 0)
            == .adventure(id: "RitC", chapter: 0, section: nil, index: nil))
        #expect(Self.book.reference(toChapter: 1)
            == .book(id: "VotR", chapter: 1, section: nil, index: nil))
    }

    @Test
    func `Heading`() {
        #expect(Self.adventure.reference(toChapter: 1, header: 1)
            == .adventure(id: "RitC", chapter: 1, section: "Rats", index: nil))
        #expect(Self.book.reference(toChapter: 1, header: 1)
            == .book(id: "VotR", chapter: 1, section: "Rats", index: nil))
    }

    @Test
    func `Headings with the same name are in order`() {
        #expect(Self.book.reference(toChapter: 1, header: 0)
            == .book(id: "VotR", chapter: 1, section: "Treasure", index: nil))
        #expect(Self.book.reference(toChapter: 1, header: 2)
            == .book(id: "VotR", chapter: 1, section: "TREASURE", index: 1))
    }

    @Test
    func `Heading with an index`() {
        #expect(Self.book.reference(toChapter: 1, header: 3)
            == .book(id: "VotR", chapter: 1, section: "Treasure", index: 7))
    }

    @Test
    func `Heading of a stat block isn't counted`() {
        #expect(Self.book.reference(toChapter: 1, header: 4)
            == .book(id: "VotR", chapter: 1, section: "Treasure", index: nil))
    }

    @Test
    func `Missing chapter or heading`() {
        #expect(Self.adventure.reference(toChapter: 2) == nil)
        #expect(Self.adventure.reference(toChapter: 0, header: 0) == nil)
        #expect(Self.book.reference(toChapter: -1) == nil)
        #expect(Self.book.reference(toChapter: 1, header: 5) == nil)
    }
}
