//
//  Prerequisite+Level+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct PrerequisiteLevelCodableTests {
    @Test
    func `Level of the character`() throws {
        try testCodable(
            json: """
            4
            """,
            value: Prerequisite.Level(4),
        )
    }

    @Test
    func `Level in a class`() throws {
        try testCodable(
            json: """
            {
                "level": 9,
                "class": {
                    "name": "Warlock"
                }
            }
            """,
            value: Prerequisite.Level(9, class: .init("Warlock")),
        )
    }

    @Test
    func `Level in a subclass`() throws {
        try testCodable(
            json: """
            {
                "level": 7,
                "class": {
                    "name": "Fighter"
                },
                "subclass": {
                    "name": "Rune Knight",
                    "source": "TCE"
                }
            }
            """,
            value: Prerequisite.Level(7, class: .init("Fighter"), subclass: .init("Rune Knight", source: "TCE")),
        )
    }

    @Test
    func `Class that is always visible`() throws {
        try testCodable(
            json: """
            {
                "level": 1,
                "class": {
                    "name": "Sorcerer",
                    "visible": true
                }
            }
            """,
            value: Prerequisite.Level(1, class: .init("Sorcerer", visibility: [.content, .list])),
        )
    }

    @Test
    func `Class that is visible in the content`() throws {
        try testCodable(
            json: """
            {
                "level": 2,
                "class": {
                    "name": "Warlock",
                    "source": "XPHB",
                    "visibleStats": true
                }
            }
            """,
            value: Prerequisite.Level(2, class: .init("Warlock", source: "XPHB", visibility: [.content])),
        )
    }

    @Test
    func `Class that is visible in lists`() throws {
        try testCodable(
            json: """
            {
                "level": 2,
                "class": {
                    "name": "Warlock",
                    "visibleList": true
                }
            }
            """,
            value: Prerequisite.Level(2, class: .init("Warlock", visibility: [.list])),
        )
    }
}
