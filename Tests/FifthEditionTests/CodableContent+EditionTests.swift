//
//  CodableContent+EditionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CodableContentEditionTests {
    static let editions: SourceEditions = ["PHB": .legacy, "XPHB": .modern]

    @Test
    func `Edition is that of the source`() {
        let feat = Feat(name: "Alert", source: "PHB", entries: []).inferringEdition(from: Self.editions)
        #expect(feat._edition == .legacy)
    }

    @Test
    func `Edition that is already set is kept`() {
        let feat = Feat(name: "Alert", source: "PHB", edition: .modern, entries: [])
        #expect(feat.inferringEdition(from: Self.editions) == feat)
    }

    @Test
    func `Edition of a source that isn't known is left out`() {
        let feat = Feat(name: "Alert", source: "HB", entries: [])
        #expect(feat.inferringEdition(from: Self.editions) == feat)
    }

    @Test
    func `Item keeps that its edition was inferred when encoded`() throws {
        let item = Item(name: "Yklwa", source: "PHB").inferringEdition(from: Self.editions)
        let decoded = try JSONDecoder().decode(Item.self, from: JSONEncoder().encode(item))
        #expect(decoded._edition == .legacy)
        #expect(decoded.statedEdition == nil)
    }

    @Test
    func `Magic variant keeps that its edition was inferred when encoded`() throws {
        let variant = MagicVariant(requirements: [.init()], inherited: Item(name: "Magic", source: "PHB"))
            .inferringEdition(from: Self.editions)
        let decoded = try JSONDecoder().decode(MagicVariant.self, from: JSONEncoder().encode(variant))
        #expect(decoded._edition == .legacy)
        #expect(decoded.isEditionInferred)
    }

    @Test
    func `Item states an edition that is set`() {
        var item = Item(name: "Dagger", source: "PHB").inferringEdition(from: ["PHB": .legacy])
        #expect(item.edition == .legacy)
        #expect(item.statedEdition == nil)

        item.edition = .modern
        #expect(item.statedEdition == .modern)

        // The edition is set in the same way without knowing the type.
        item.isEditionInferred = true
        var content: any PublishedContent = item
        content.edition = .legacy
        #expect((content as? Item)?.statedEdition == .legacy)
    }
}
