//
//  HomebrewTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct HomebrewTests {
    /// Metadata of homebrew for the tests.
    static let meta = Homebrew.Meta(
        sources: [.init(source: "HB", abbreviation: "HB", name: "Homebrew", version: "1.0")],
        added: Date(timeIntervalSince1970: 0),
        lastModified: Date(timeIntervalSince1970: 0),
        edition: .modern,
    )

    @Test
    func `Each collection has content of one kind`() {
        let homebrew = Homebrew(
            meta: Self.meta,
            creatures: [Creature(name: "Goblin", source: "HB")],
            conditions: [.init(name: "Dizzy", source: "HB", entries: ["The room spins."])],
        )
        let names = Homebrew.collections.reduce(into: [Entity: [String]]()) { names, collection in
            let content = collection.content(of: homebrew)
            if !content.isEmpty { names[collection.entity] = content.map(\.name) }
        }
        #expect(names == [.creature: ["Goblin"], .condition: ["Dizzy"]])
        #expect(Set(Homebrew.collections.map(\.entity)).count == Homebrew.collections.count)
    }
}
