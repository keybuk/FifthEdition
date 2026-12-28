//
//  ComicSpeechTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Testing
@testable import FifthEditionUI

struct ComicSpeechTests {
    /// Image of a speaker on the left.
    static let left = Entry.Image(href: .path("book/left.webp"), style: .comicSpeakerLeft)

    /// Image of a speaker on the right.
    static let right = Entry.Image(href: .path("book/right.webp"), style: .comicSpeakerRight)

    @Test
    func `Speech lasts until the next speaker`() {
        let speeches = ComicSpeech.speeches(in: [
            .image(Self.left),
            "One.",
            "Two.",
            .image(Self.right),
            "Three.",
        ])
        #expect(speeches == [
            ComicSpeech(speaker: Self.left, entries: ["One.", "Two."]),
            ComicSpeech(speaker: Self.right, entries: ["Three."]),
        ])
    }

    @Test
    func `Entries before the first speaker have none`() {
        let speeches = ComicSpeech.speeches(in: ["Later...", "Much later...", .image(Self.left), "One."])
        #expect(speeches == [
            ComicSpeech(speaker: nil, entries: ["Later...", "Much later..."]),
            ComicSpeech(speaker: Self.left, entries: ["One."]),
        ])
    }

    @Test
    func `Image that isn't of a speaker is part of the speech`() {
        let image: Entry = .image(.init(href: .path("book/map.webp")))
        let speeches = ComicSpeech.speeches(in: [.image(Self.left), image])
        #expect(speeches == [ComicSpeech(speaker: Self.left, entries: [image])])
    }

    @Test
    func `No entries`() {
        #expect(ComicSpeech.speeches(in: []).isEmpty)
    }
}
