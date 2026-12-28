//
//  Entry+Link+ReferenceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryLinkReferenceTests {
    @Test
    func `Page without hash`() {
        let link = Entry.Link.Internal(path: "index.html")
        #expect(link.reference == .page(path: "index.html", hash: nil))
    }

    @Test
    func `Hash is encoded`() {
        let link = Entry.Link.Internal(path: "spells.html", hash: "Tasha's Café: 100%")
        #expect(link.reference == .page(path: "spells.html", hash: "tasha's%20caf%c3%a9%3a%20100%25"))
    }

    @Test
    func `Hash already encoded is as written`() {
        let link = Entry.Link.Internal(path: "spells.html", hash: "magic%20missile_xphb", hashPreEncoded: true)
        #expect(link.reference == .page(path: "spells.html", hash: "magic%20missile_xphb"))
    }

    @Test
    func `Subhashes follow the hash`() {
        let link = Entry.Link.Internal(path: "spells.html", hash: "fireball_phb", subhashes: [
            .init(key: "Filter", values: ["Level 3", "Evocation"]),
            .init(key: "page", values: ["a%2fb"], preEncoded: true),
        ])
        #expect(link.reference
            == .page(path: "spells.html", hash: "fireball_phb,filter:level%203~evocation,page:a%2fb"))
    }

    @Test
    func `Subhash without hash`() {
        let link = Entry.Link.Internal(path: "spells.html", subhashes: [.init(key: "page", values: ["2"])])
        #expect(link.reference == .page(path: "spells.html", hash: ",page:2"))
    }
}
