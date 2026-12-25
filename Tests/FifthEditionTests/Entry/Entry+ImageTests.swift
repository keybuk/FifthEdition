//
//  Entry+ImageTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct EntryImageStyleTests {
    static let expectedValues: [(Entry.Image.Style, String)] = [
        (.comicSpeakerLeft, "comic-speaker-left"),
        (.comicSpeakerRight, "comic-speaker-right"),
        (.deitySymbol, "deity-symbol"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.Image.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.Image.Style(rawValue: rawValue) == style)
    }

    @Test
    func `Unknown style has no case`() {
        #expect(Entry.Image.Style(rawValue: "comic-SpideySense") == nil)
    }
}
