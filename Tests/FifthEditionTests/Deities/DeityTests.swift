//
//  DeityTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct DeityTitleTests {
    @Test
    func `Title as string`() throws {
        try testCodable(json: "\"God of justice\"", value: Deity.Title("God of justice"))
    }

    @Test
    func `init(rawValue:) sets rawValue`() {
        #expect(Deity.Title(rawValue: "God of justice").rawValue == "God of justice")
    }

    @Test
    func `init(_:) sets rawValue`() {
        #expect(Deity.Title("God of justice") == Deity.Title(rawValue: "God of justice"))
    }

    @Test
    func `Title from string literal`() {
        #expect("God of justice" as Deity.Title == Deity.Title("God of justice"))
    }
}
