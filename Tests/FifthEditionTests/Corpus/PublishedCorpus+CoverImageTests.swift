//
//  PublishedCorpus+CoverImageTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Foundation
import Testing

struct PublishedCorpusCoverImageTests {
    @Test
    func `Cover with a credit`() {
        let book = Book(
            name: "Vermin of the Realms",
            id: "VotR",
            source: "VotR",
            group: .homebrew,
            published: Date(timeIntervalSince1970: 0),
            cover: .path("covers/VotR.webp"),
            coverCredit: "A Rat",
        )
        #expect(book.coverImage == Entry.Image(
            href: .path("covers/VotR.webp"),
            credit: "A Rat",
            altText: "Vermin of the Realms",
            maxWidth: 300,
        ))
    }

    @Test
    func `Cover without a credit`() {
        let adventure = Adventure(
            name: "Rats in the Cellar",
            id: "RitC",
            source: "RitC",
            group: .homebrew,
            published: Date(timeIntervalSince1970: 0),
            level: .range(1...2),
            storyline: .init(rawValue: "Vermin"),
            cover: .path("covers/RitC.webp"),
        )
        #expect(adventure.coverImage == Entry.Image(
            href: .path("covers/RitC.webp"),
            altText: "Rats in the Cellar",
            maxWidth: 300,
        ))
    }

    @Test
    func `No cover`() {
        let book = Book(
            name: "Vermin of the Realms",
            id: "VotR",
            source: "VotR",
            group: .homebrew,
            published: Date(timeIntervalSince1970: 0),
        )
        #expect(book.coverImage == nil)
    }
}
