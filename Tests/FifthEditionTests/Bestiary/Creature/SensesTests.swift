//
//  SensesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct CreatureSenseCodableTests {
    @Test
    func `Creature sense encodes string`() throws {
        try testCodable(
            json: """
            "blindsight 60 ft."
            """,
            value: Creature.Sense.sense(.blindsight, range: 60),
        )
    }

    @Test
    func `Creature sense encodes note in description`() throws {
        try testCodable(
            json: """
            "blindsight 60 ft. (blind beyond this radius)"
            """,
            value: Creature.Sense.sense(.blindsight, range: 60, note: "(blind beyond this radius)"),
        )
    }

    @Test
    func `Creature sense encodes special`() throws {
        try testCodable(
            json: """
            "custardsense 60 ft."
            """,
            value: Creature.Sense.special("custardsense 60 ft."),
        )
    }
}

struct CreatureSenseComparableTests {
    @Test
    func `sense(:_) compare by value`() {
        #expect(Creature.Sense.sense(.blindsight, range: 60, note: nil) < Creature.Sense.sense(
            .darkvision,
            range: 60,
            note: nil,
        ))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(Creature.Sense.special("a") < Creature.Sense.special("b"))
    }

    @Test
    func `sense(:_) compares less than special(:_)`() {
        #expect(Creature.Sense.sense(.blindsight, range: 60, note: nil) < Creature.Sense.special("a"))
    }
}

struct CreatureSenseInitTests {
    @Test(arguments: Sense.allCases.filter { $0 != .superiorDarkvision })
    func `init(string:) parses sense with range`(sense: Sense) {
        let creatureSense = Creature.Sense(string: "\(sense.rawValue) 60 ft.")
        #expect(creatureSense == .sense(sense, range: 60))
    }

    @Test(arguments: Sense.allCases.filter { $0 != .superiorDarkvision })
    func `init(string:) parses capitalized sense`(sense: Sense) {
        let creatureSense = Creature.Sense(string: "\(sense.rawValue.capitalized) 60 ft.")
        #expect(creatureSense == .sense(sense, range: 60))
    }

    @Test
    func `init(string:) parses sense without whitespace`() {
        let creatureSense = Creature.Sense(string: "blindsight 60ft.")
        #expect(creatureSense == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses sense with capitalized unit`() {
        let creatureSense = Creature.Sense(string: "Blindsight 60 Ft.")
        #expect(creatureSense == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses sense with verbose unit`() {
        let creatureSense = Creature.Sense(string: "blindsight 60 feet")
        #expect(creatureSense == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses sense without unit`() {
        let creatureSense = Creature.Sense(string: "blindsight 60")
        #expect(creatureSense == .sense(.blindsight, range: 60))
    }

    @Test
    func `init(string:) parses additional text after sense as note`() {
        let creatureSense = Creature.Sense(string: "blindsight 120 ft. (blind beyond this radius)")
        #expect(creatureSense == .sense(.blindsight, range: 120, note: "(blind beyond this radius)"))
    }

    @Test
    func `init(string:) parses unknown text as special`() {
        let creatureSense = Creature.Sense(string: "custardsense 60 ft.")
        #expect(creatureSense == .special("custardsense 60 ft."))
    }
}

struct CreatureSenseStringTests {
    @Test
    func `string returns string and range`() {
        let creatureSense = Creature.Sense.sense(.blindsight, range: 60)
        #expect(creatureSense.string == "blindsight 60 ft.")
    }

    @Test
    func `string returns note`() {
        let creatureSense = Creature.Sense.sense(.blindsight, range: 60, note: "(blind beyond this radius)")
        #expect(creatureSense.string == "blindsight 60 ft. (blind beyond this radius)")
    }

    @Test
    func `string returns special`() {
        let creatureSense = Creature.Sense.special("custardsense 60 ft.")
        #expect(creatureSense.string == "custardsense 60 ft.")
    }
}
