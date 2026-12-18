//
//  MarkupReference+URLTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import Foundation
import Testing
@testable import FifthEditionUI

struct MarkupReferenceURLTests {
    @Test(arguments: [
        MarkupReference.content(.spell, name: "fireball", source: nil),
        .content(.spell, name: "fireball", source: "XPHB"),
        .content(.item, name: "potion of healing & more?", source: "XDMG"),
        .adventure(id: "LMoP", chapter: 2, section: "Cragmaw Hideout", index: nil),
        .audio(path: "adventure/GoS/saltmarsh-shanty.opus"),
        .characterClass(name: "Fighter", source: "XPHB", subclassName: "Champion", subclassSource: nil, feature: nil),
        .filter(page: "spells", filters: ["level=1;2", "class=wizard"]),
        .loader(path: "creature/Kobold Press; Tome of Beasts.json", mode: nil),
    ])
    func `url round-trips`(reference: MarkupReference) throws {
        let url = try #require(reference.url)
        #expect(MarkupReference(url: url) == reference)
    }

    @Test
    func `url is the same for equal references`() {
        let reference = MarkupReference.quickReference(name: "Cover", source: nil, chapter: 3, header: nil)
        let equal = MarkupReference.quickReference(name: "Cover", source: nil, chapter: 3, header: nil)
        #expect(reference.url != nil)
        #expect(reference.url == equal.url)
    }

    @Test(arguments: [
        "https://5e.tools",
        "mailto:nobody@example.com",
        "fifthedition:roll?value=%7B%7D",
        "fifthedition:reference",
        "fifthedition:reference?value=fireball",
    ])
    func `init returns nil for another URL`(string: String) throws {
        let url = try #require(URL(string: string))
        #expect(MarkupReference(url: url) == nil)
    }
}
