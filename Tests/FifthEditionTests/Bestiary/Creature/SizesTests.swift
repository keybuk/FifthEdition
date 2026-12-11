//
//  SizesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct CreatureSizesInitTests {
    @Test
    func `init(_:) sets single size`() {
        let sizes = Creature.Sizes(.large)
        #expect(sizes.sizes == [.large])
    }

    @Test
    func `init(_:) sets multiple sizes`() {
        let sizes = Creature.Sizes([.small, .medium])
        #expect(sizes.sizes == [.small, .medium])
    }

    @Test
    func `init(_:note:) sets size and note`() {
        let sizes = Creature.Sizes(.medium, note: "or smaller")
        #expect(sizes.sizes == [.medium])
        #expect(sizes.note == "or smaller")
    }

    @Test
    func `init(_:note:) sets sizes and note`() {
        let sizes = Creature.Sizes([.small, .medium], note: "depending on age")
        #expect(sizes.sizes == [.small, .medium])
        #expect(sizes.note == "depending on age")
    }

    @Test
    func `init(arrayLiteral:) sets sizes`() {
        let sizes: Creature.Sizes = [.small, .medium]
        #expect(sizes.sizes == [.small, .medium])
    }
}
